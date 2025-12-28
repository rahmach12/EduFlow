
import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { FormationService } from '../services/formation.service';
import { InscriptionService } from '../services/inscription.service';
import { AuthService } from '../services/auth.service';
import { UserService } from '../services/user.service';

@Component({
    selector: 'app-admin-dashboard',
    standalone: true,
    imports: [CommonModule, FormsModule],
    template: `
    <div class="admin-layout">
      <!-- Sidebar -->
      <aside class="admin-sidebar glass-card m-3">
        <div class="p-4 mb-4 text-center">
          <div class="admin-avatar mx-auto mb-3">A</div>
          <h6 class="fw-bold mb-0">Administrateur</h6>
          <span class="smaller text-muted">Contrôle Total</span>
        </div>
        
        <nav class="px-3">
          <button class="nav-btn" [class.active]="view === 'stats'" (click)="view = 'stats'">
            <span class="me-2">📊</span> Statistiques
          </button>
          <button class="nav-btn" [class.active]="view === 'formations'" (click)="view = 'formations'">
            <span class="me-2">📚</span> Formations
          </button>
          <button class="nav-btn" [class.active]="view === 'users'" (click)="view = 'users'">
            <span class="me-2">👥</span> Utilisateurs
          </button>
          <button class="nav-btn" [class.active]="view === 'inscriptions'" (click)="view = 'inscriptions'">
            <span class="me-2">📝</span> Inscriptions
          </button>
        </nav>

        <div class="mt-auto p-4">
          <button class="btn btn-outline-danger btn-sm w-100 rounded-pill" (click)="logout()">
            Quitter
          </button>
        </div>
      </aside>

      <!-- Main Content -->
      <main class="admin-main p-4">
        <!-- Loading Overlay -->
        <div *ngIf="loading" class="loading-overlay">
          <div class="spinner-border text-primary"></div>
        </div>

        <!-- Stats View -->
        <div *ngIf="view === 'stats'" class="animate-fade-in">
          <h2 class="fw-bold mb-5 text-gradient">Vue d'ensemble</h2>
          
          <div class="row g-4 mb-5">
            <!-- Formations -->
            <div class="col-md-3">
              <div class="glass-card p-4 d-flex align-items-center justify-content-between border-primary-glow hover-scale">
                <div>
                  <p class="text-muted smaller text-uppercase fw-bold mb-1">Formations</p>
                  <h2 class="fw-bold mb-0 display-6">{{ formations.length }}</h2>
                </div>
                <div class="fs-1 opacity-25">📚</div>
              </div>
            </div>
            <!-- Inscriptions -->
            <div class="col-md-3">
              <div class="glass-card p-4 d-flex align-items-center justify-content-between border-secondary-glow hover-scale">
                <div>
                  <p class="text-muted smaller text-uppercase fw-bold mb-1">Inscriptions</p>
                  <h2 class="fw-bold mb-0 display-6">{{ allInscriptions.length }}</h2>
                </div>
                <div class="fs-1 opacity-25">📝</div>
              </div>
            </div>
            <!-- Utilisateurs -->
            <div class="col-md-3">
              <div class="glass-card p-4 d-flex align-items-center justify-content-between border-warning-glow hover-scale">
                <div>
                  <p class="text-muted smaller text-uppercase fw-bold mb-1">Utilisateurs</p>
                  <h2 class="fw-bold mb-0 display-6">{{ users.length }}</h2>
                </div>
                <div class="fs-1 opacity-25">👥</div>
              </div>
            </div>
            <!-- Heures -->
            <div class="col-md-3">
              <div class="glass-card p-4 d-flex align-items-center justify-content-between border-accent-glow hover-scale">
                <div>
                  <p class="text-muted smaller text-uppercase fw-bold mb-1">Volume Horaire</p>
                  <h2 class="fw-bold mb-0 display-6">{{ getTotalHours() }}h</h2>
                </div>
                <div class="fs-1 opacity-25">⏱️</div>
              </div>
            </div>
          </div>

          <div class="glass-card p-5">
            <h5 class="fw-bold mb-4">Ajouter une Nouvelle Formation</h5>
            <div class="row g-3">
              <div class="col-md-5">
                <input type="text" class="form-control form-control-premium" placeholder="Titre" [(ngModel)]="newFormation.titre">
              </div>
              <div class="col-md-2">
                <input type="number" class="form-control form-control-premium" placeholder="Heures" [(ngModel)]="newFormation.duree">
              </div>
              <div class="col-md-12">
                <textarea class="form-control form-control-premium" placeholder="Description" [(ngModel)]="newFormation.description" rows="2"></textarea>
              </div>
              <div class="col-md-12 text-end">
                <button class="btn btn-premium px-5" (click)="addFormation()" [disabled]="loading">Créer</button>
              </div>
            </div>
          </div>
        </div>

        <!-- Formations View -->
        <div *ngIf="view === 'formations'" class="animate-fade-in">
           <div class="d-flex justify-content-between align-items-center mb-4 text-start">
             <h3 class="fw-bold mb-0">Gestion des Formations</h3>
             <div class="search-box">
                <input type="text" class="form-control form-control-premium" placeholder="Rechercher..." [(ngModel)]="searchQuery">
             </div>
           </div>

           <div class="glass-card overflow-hidden">
             <table class="table table-hover align-middle mb-0 text-start">
               <thead>
                 <tr class="bg-surface">
                   <th class="ps-4">ID</th>
                   <th>Titre</th>
                   <th>Description</th>
                   <th>Durée</th>
                   <th class="text-end pe-4">Actions</th>
                 </tr>
               </thead>
               <tbody>
                 <tr *ngFor="let f of filteredFormations()">
                   <td class="ps-4 text-muted small">#{{ f.id }}</td>
                   <td class="fw-bold">{{ f.titre }}</td>
                   <td class="text-muted small w-50">{{ f.description }}</td>
                   <td><span class="badge bg-primary-subtle text-primary">{{ f.duree }}h</span></td>
                   <td class="text-end pe-4">
                     <button class="btn btn-icon-only text-danger" (click)="deleteFormation(f.id)">
                       🗑️
                     </button>
                   </td>
                 </tr>
                 <tr *ngIf="formations.length === 0">
                   <td colspan="5" class="text-center py-4">Aucune formation trouvée</td>
                 </tr>
               </tbody>
             </table>
           </div>
        </div>

        <!-- Users View -->
        <div *ngIf="view === 'users'" class="animate-fade-in">
           <h3 class="fw-bold mb-4 text-start">Utilisateurs Enregistrés</h3>
           <div class="glass-card overflow-hidden">
             <table class="table table-hover align-middle mb-0 text-start">
               <thead>
                 <tr class="bg-surface">
                   <th class="ps-4">ID</th>
                   <th>Nom</th>
                   <th>Email</th>
                   <th class="pe-4">Actions</th>
                 </tr>
               </thead>
               <tbody>
                 <tr *ngFor="let u of users">
                   <td class="ps-4 text-muted small">#{{ u.id }}</td>
                   <td class="fw-bold">{{ u.name || 'N/A' }}</td>
                   <td>{{ u.email }}</td>
                   <td class="pe-4">
                     <button class="btn btn-icon-only text-danger" (click)="deleteUser(u.id)">🗑️</button>
                   </td>
                 </tr>
                 <tr *ngIf="users.length === 0">
                   <td colspan="4" class="text-center py-4">Aucun utilisateur trouvé</td>
                 </tr>
               </tbody>
             </table>
           </div>
        </div>

        <!-- Inscriptions View -->
        <div *ngIf="view === 'inscriptions'" class="animate-fade-in">
           <h3 class="fw-bold mb-4 text-start">Toutes les Inscriptions</h3>
           <div class="glass-card overflow-hidden">
             <table class="table table-hover align-middle mb-0 text-start">
               <thead>
                 <tr class="bg-surface">
                   <th class="ps-4">ID</th>
                   <th>Étudiant</th>
                   <th>Formation</th>
                   <th>Date</th>
                   <th class="pe-4">Statut</th>
                 </tr>
               </thead>
               <tbody>
                 <tr *ngFor="let ins of allInscriptions">
                   <td class="ps-4 text-muted small">#{{ ins.id }}</td>
                   <td>{{ getUserEmail(ins.etudiantId) }}</td>
                   <td class="fw-bold">{{ getFormationTitle(ins.formationId) }}</td>
                   <td>{{ ins.dateInscription | date:'shortDate' }}</td>
                   <td class="pe-4">
                     <span class="badge" [class.bg-success]="ins.statut === 'VALIDE' || ins.statut === 'Payé' || ins.statut === 'SUCCEEDED'" [class.bg-warning]="ins.statut !== 'VALIDE'">
                       {{ ins.statut || 'EN ATTENTE' }}
                     </span>
                   </td>
                 </tr>
                 <tr *ngIf="allInscriptions.length === 0">
                   <td colspan="5" class="text-center py-4">Aucune inscription trouvée</td>
                 </tr>
               </tbody>
             </table>
           </div>
        </div>
      </main>
    </div>
  `,
    styles: [`
    .admin-layout {
      display: grid;
      grid-template-columns: 280px 1fr;
      min-height: 100vh;
      background: var(--background);
      color: white;
    }

    .admin-sidebar {
      height: calc(100vh - 40px);
      position: sticky;
      top: 20px;
      display: flex;
      flex-direction: column;
      z-index: 100;
    }

    .admin-avatar {
      width: 64px;
      height: 64px;
      background: linear-gradient(135deg, var(--primary), var(--secondary));
      border-radius: 20px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.5rem;
      font-weight: bold;
      color: white;
    }

    .nav-btn {
      width: 100%;
      background: transparent;
      border: none;
      color: var(--text-muted);
      padding: 12px 20px;
      border-radius: 12px;
      text-align: left;
      transition: all 0.3s;
      margin-bottom: 5px;
    }

    .nav-btn:hover, .nav-btn.active {
      background: rgba(255,255,255,0.05);
      color: white;
      transform: translateX(5px);
    }

    .nav-btn.active {
      background: var(--surface);
      border: 1px solid var(--glass-border);
    }

    .border-primary-glow { border-left: 4px solid var(--primary); }
    .border-secondary-glow { border-left: 4px solid var(--secondary); }
    .border-warning-glow { border-left: 4px solid var(--secondary); }
    .border-accent-glow { border-left: 4px solid var(--accent); }

    .smaller { font-size: 0.75rem; }
    
    .btn-icon-only {
      background: transparent;
      border: none;
      padding: 8px;
      border-radius: 8px;
      cursor: pointer;
    }

    .btn-icon-only:hover {
      background: rgba(239, 68, 68, 0.1);
    }

    .bg-surface { background: rgba(255, 255, 255, 0.05); }
    
    table { color: white; border-collapse: separate; border-spacing: 0; width: 100%; }
    th { font-weight: 600; font-size: 0.85rem; color: var(--text-muted); padding: 12px; }
    td { padding: 12px; border-bottom: 1px solid rgba(255,255,255,0.05); }

    .search-box .form-control {
      width: 300px;
      border-radius: 12px;
    }

    .loading-overlay {
      position: fixed;
      top: 0; left: 0; right: 0; bottom: 0;
      background: rgba(0,0,0,0.5);
      display: flex;
      align-items: center;
      justify-content: center;
      z-index: 1000;
    }
  `]
})
export class AdminDashboardComponent implements OnInit {
    view: 'stats' | 'formations' | 'users' | 'inscriptions' = 'stats';
    formations: any[] = [];
    users: any[] = [];
    allInscriptions: any[] = [];
    newFormation = { titre: '', description: '', duree: 0 };
    searchQuery = '';
    loading = false;

    constructor(
        private formationService: FormationService,
        private inscriptionService: InscriptionService,
        private userService: UserService,
        private authService: AuthService
    ) { }

    ngOnInit() {
        this.refreshData();
    }

    refreshData() {
        this.loading = true;
        this.formationService.getAllFormations().subscribe({
            next: (data) => {
                this.formations = data || [];
                this.loadUsers();
                this.loadAllInscriptions();
            },
            error: () => this.loading = false
        });
    }

    loadUsers() {
        this.userService.getAllUsers().subscribe({
            next: (data) => this.users = data || [],
            error: () => { }
        });
    }

    loadAllInscriptions() {
        this.inscriptionService.getAllInscriptions().subscribe({
            next: (data) => {
                this.allInscriptions = data || [];
                this.loading = false;
            },
            error: () => this.loading = false
        });
    }

    addFormation() {
        if (!this.newFormation.titre || !this.newFormation.duree) return;
        this.loading = true;
        this.formationService.createFormation(this.newFormation).subscribe({
            next: () => {
                this.refreshData();
                this.newFormation = { titre: '', description: '', duree: 0 };
            },
            error: () => {
                alert('Erreur lors de la création');
                this.loading = false;
            }
        });
    }

    deleteFormation(id: number) {
        this.loading = true;
        this.formationService.deleteFormation(id).subscribe({
            next: () => {
                this.refreshData();
                alert('Formation supprimée !');
            },
            error: (err) => {
                console.error(err);
                alert('Impossible de supprimer cette formation (des inscriptions sont probablement liées).');
                this.loading = false;
            }
        });
    }

    deleteUser(id: number) {
        this.loading = true;
        this.userService.deleteUser(id).subscribe({
            next: () => {
                this.loadUsers();
                this.loading = false;
                alert('Utilisateur supprimé !');
            },
            error: () => {
                alert('Erreur lors de la suppression de l\'utilisateur.');
                this.loading = false;
            }
        });
    }

    filteredFormations() {
        if (!this.searchQuery) return this.formations;
        return this.formations.filter(f =>
            f.titre.toLowerCase().includes(this.searchQuery.toLowerCase()) ||
            f.description.toLowerCase().includes(this.searchQuery.toLowerCase())
        );
    }

    getTotalHours(): number {
        return this.formations.reduce((s, f) => s + (f.duree || 0), 0);
    }

    getFormationTitle(id: number) {
        return this.formations.find(f => f.id === id)?.titre || ('Formation #' + id);
    }

    getUserEmail(id: number) {
        return this.users.find(u => u.id === id)?.email || ('User #' + id);
    }

    logout() {
        this.authService.logout();
    }
}
