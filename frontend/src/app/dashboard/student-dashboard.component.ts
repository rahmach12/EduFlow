
import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormationService } from '../services/formation.service';
import { InscriptionService } from '../services/inscription.service';
import { PaymentService } from '../services/payment.service';

@Component({
  selector: 'app-student-dashboard',
  standalone: true,
  imports: [CommonModule],
  template: `
    <div class="container py-4">
      <!-- Header -->
      <div class="d-flex justify-content-between align-items-center mb-5 animate-fade-in">
        <div>
          <h1 class="display-5 fw-bold text-gradient mb-1">Espace Étudiant</h1>
          <p class="text-muted">Gérez vos formations et votre apprentissage</p>
        </div>
        <div class="d-flex gap-3">
          <div class="glass-card px-4 py-2 d-flex align-items-center">
            <div class="stat-dot bg-success me-2"></div>
            <span class="small fw-bold">{{ myInscriptions.length }} Inscriptions</span>
          </div>
        </div>
      </div>

      <!-- Main Tabs -->
      <div class="row g-4">
        <!-- Sidebar / Navigation -->
        <div class="col-lg-3">
          <div class="glass-card p-3 mb-4 sticky-top" style="top: 100px; z-index: 10;">
            <nav class="nav flex-column gap-2 text-start">
              <button class="nav-link-premium active" (click)="setView('catalogue')" [class.active]="view === 'catalogue'">
                <span class="icon">📚</span> Catalogue
              </button>
              <button class="nav-link-premium" (click)="setView('my')" [class.active]="view === 'my'">
                <span class="icon">📝</span> Mes Formations
              </button>
              <button class="nav-link-premium" (click)="setView('payments')" [class.active]="view === 'payments'">
                <span class="icon">💳</span> Paiements
              </button>
            </nav>
          </div>
        </div>

        <!-- Content Area -->
        <div class="col-lg-9">
          <!-- Catalogue View -->
          <div *ngIf="view === 'catalogue'" class="animate-fade-in">
            <h3 class="fw-bold mb-4">Formations Disponibles</h3>
            <div *ngIf="loading" class="text-center py-5">
              <div class="spinner-border text-primary" role="status"></div>
            </div>
            
            <div class="row g-4" *ngIf="!loading">
              <div class="col-md-6" *ngFor="let f of formations; let i = index">
                <div class="glass-card h-100 formation-card p-4" [style.animation-delay]="i * 0.1 + 's'">
                  <div class="d-flex justify-content-between mb-3">
                    <div class="formation-badge">{{ f.duree }}h de cours</div>
                    <div class="price-tag">Gratuit</div>
                  </div>
                  <h5 class="fw-bold mb-2">{{ f.titre }}</h5>
                  <p class="text-muted small mb-4 line-clamp-2">{{ f.description }}</p>
                  
                  <button 
                    class="btn w-100 py-2 d-flex align-items-center justify-content-center gap-2" 
                    [class.btn-premium]="!isInscribed(f.id)"
                    [class.btn-outline-success]="isInscribed(f.id)"
                    (click)="inscrire(f.id)"
                    [disabled]="isInscribed(f.id) || processing">
                    <span *ngIf="!isInscribed(f.id)">🚀 S'inscrire maintenant</span>
                    <span *ngIf="isInscribed(f.id)">✅ Déjà inscrit</span>
                  </button>
                </div>
              </div>
            </div>
          </div>

          <!-- My Enrollments View -->
          <div *ngIf="view === 'my'" class="animate-fade-in">
            <h3 class="fw-bold mb-4">Mes Formations</h3>
            <div *ngIf="myInscriptions.length === 0" class="glass-card p-5 text-center">
              <p class="text-muted mb-3">Vous n'êtes inscrit à aucune formation.</p>
              <button class="btn btn-premium btn-sm" (click)="setView('catalogue')">Voir le catalogue</button>
            </div>

            <div class="d-flex flex-column gap-3" *ngIf="myInscriptions.length > 0">
              <div class="glass-card p-3" *ngFor="let ins of myInscriptions">
                <div class="d-flex align-items-center gap-4">
                  <div class="formation-status-icon" [class.paid]="isPaid(ins.id)">
                    {{ isPaid(ins.id) ? '✓' : '⌛' }}
                  </div>
                  <div class="flex-grow-1 text-start">
                    <h6 class="fw-bold mb-0">{{ getFormationTitle(ins.formationId) }}</h6>
                    <p class="text-muted smaller mb-0">Inscrit le {{ ins.dateInscription | date:'dd/MM/yyyy' }}</p>
                  </div>
                  <div class="text-end">
                    <span class="badge mb-2 d-block" [class.bg-success]="isPaid(ins.id)" [class.bg-warning]="!isPaid(ins.id)">
                      {{ isPaid(ins.id) ? 'Payé' : 'En attente' }}
                    </span>
                    <button *ngIf="!isPaid(ins.id)" 
                            class="btn btn-sm btn-action-premium" 
                            (click)="pay(ins.id)"
                            [disabled]="processing">
                      💳 Payer 150€
                    </button>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Payments View -->
          <div *ngIf="view === 'payments'" class="animate-fade-in">
            <h3 class="fw-bold mb-4">Historique des Paiements</h3>
            <div class="glass-card overflow-hidden">
               <table class="table table-hover text-start mb-0">
                  <thead class="bg-surface">
                    <tr>
                      <th class="ps-4">ID</th>
                      <th>Formation</th>
                      <th>Montant</th>
                      <th>Date</th>
                      <th class="pe-4">Statut</th>
                    </tr>
                  </thead>
                  <tbody>
                    <tr *ngFor="let p of payments">
                      <td class="ps-4">#{{ p.id }}</td>
                      <td>{{ getFormationTitleFromInscription(p.inscriptionId) }}</td>
                      <td class="fw-bold">{{ p.montant }}€</td>
                      <td>{{ p.datePaiement | date:'shortDate' }}</td>
                      <td class="pe-4">
                        <span class="badge bg-success" *ngIf="p.status === 'SUCCEEDED'">Réussi</span>
                        <span class="badge bg-danger" *ngIf="p.status === 'FAILED'">Échec</span>
                      </td>
                    </tr>
                    <tr *ngIf="payments.length === 0">
                      <td colspan="5" class="text-center py-4 text-muted">Aucun paiement enregistré</td>
                    </tr>
                  </tbody>
               </table>
            </div>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .text-gradient {
      background: linear-gradient(135deg, #fff 0%, #a5b4fc 100%);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
    }

    .stat-dot { width: 8px; height: 8px; border-radius: 50%; }

    .nav-link-premium {
      background: transparent;
      border: 1px solid transparent;
      color: var(--text-muted);
      padding: 12px 20px;
      border-radius: 12px;
      transition: all 0.3s ease;
      display: flex;
      align-items: center;
      gap: 12px;
      width: 100%;
    }

    .nav-link-premium:hover {
      background: rgba(255, 255, 255, 0.05);
      color: white;
    }

    .nav-link-premium.active {
      background: var(--surface);
      border-color: var(--glass-border);
      color: white;
      box-shadow: 0 4px 15px rgba(0,0,0,0.2);
    }

    .formation-card {
      border: 1px solid var(--glass-border);
      transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    }

    .formation-card:hover {
      border-color: var(--primary);
    }

    .formation-badge {
      font-size: 0.75rem;
      font-weight: 700;
      color: var(--accent);
      text-transform: uppercase;
      letter-spacing: 0.05em;
    }

    .price-tag {
      font-weight: 700;
      color: var(--success);
      font-size: 0.9rem;
    }

    .btn-action-premium {
      background: var(--primary);
      color: white;
      border-radius: 8px;
      font-weight: 600;
      transition: all 0.2s;
    }

    .btn-action-premium:hover {
      filter: brightness(1.2);
      transform: translateY(-2px);
    }

    .formation-status-icon {
      width: 42px;
      height: 42px;
      background: var(--surface);
      border-radius: 10px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-weight: bold;
      color: var(--text-muted);
    }

    .formation-status-icon.paid {
      background: rgba(16, 185, 129, 0.1);
      color: var(--success);
      border: 1px solid rgba(16, 185, 129, 0.2);
    }

    .line-clamp-2 {
      display: -webkit-box;
      -webkit-line-clamp: 2;
      -webkit-box-orient: vertical;
      overflow: hidden;
    }

    .smaller { font-size: 0.8rem; }

    table { color: white; }
    .bg-surface { background: rgba(255, 255, 255, 0.05); }
  `]
})
export class StudentDashboardComponent implements OnInit {
  view: 'catalogue' | 'my' | 'payments' = 'catalogue';
  formations: any[] = [];
  myInscriptions: any[] = [];
  payments: any[] = [];
  loading = true;
  processing = false;

  constructor(
    private formationService: FormationService,
    private inscriptionService: InscriptionService,
    private paymentService: PaymentService
  ) { }

  ngOnInit() {
    this.loadData();
  }

  loadData() {
    this.loading = true;
    this.formationService.getAllFormations().subscribe({
      next: (data: any) => {
        this.formations = data;
        this.loadInscriptions();
        this.loadPayments();
      },
      error: () => this.loading = false
    });
  }

  loadInscriptions() {
    this.inscriptionService.getMyInscriptions().subscribe({
      next: (data: any) => {
        this.myInscriptions = data;
        this.loading = false;
      },
      error: () => this.loading = false
    });
  }

  loadPayments() {
    this.paymentService.getMyPayments().subscribe({
      next: (data: any) => this.payments = data || [],
      error: () => { }
    });
  }

  setView(v: 'catalogue' | 'my' | 'payments') {
    this.view = v;
  }

  inscrire(formationId: number) {
    this.processing = true;
    this.inscriptionService.inscrire(formationId).subscribe({
      next: () => {
        this.loadInscriptions();
        this.processing = false;
        this.setView('my');
      },
      error: () => {
        alert('Erreur lors de l\'inscription.');
        this.processing = false;
      }
    });
  }

  pay(inscriptionId: number) {
    this.processing = true;
    const paymentData = {
      inscriptionId: inscriptionId,
      montant: 150.0,
      modePaiement: 'CARTE_BANCAIRE'
    };

    this.paymentService.processPayment(paymentData).subscribe({
      next: (res: any) => {
        alert('Paiement réussi !');
        this.loadPayments();
        this.loadInscriptions(); // To update status
        this.processing = false;
        this.setView('payments');
      },
      error: (err: any) => {
        alert('Erreur lors du paiement.');
        this.processing = false;
      }
    });
  }

  isInscribed(formationId: number): boolean {
    return this.myInscriptions.some(i => i.formationId === formationId);
  }

  isPaid(inscriptionId: number): boolean {
    return this.payments.some(p => p.inscriptionId === inscriptionId && p.status === 'SUCCEEDED');
  }

  getFormationTitle(formationId: number): string {
    return this.formations.find(f => f.id === formationId)?.titre || 'Formation';
  }

  getFormationTitleFromInscription(inscriptionId: number): string {
    const ins = this.myInscriptions.find(i => i.id === inscriptionId);
    return ins ? this.getFormationTitle(ins.formationId) : 'N/A';
  }
}
