
import { Component } from '@angular/core';
import { AuthService } from '../services/auth.service';
import { Router, RouterLink } from '@angular/router';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-register',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterLink],
  template: `
    <div class="container pb-5">
      <div class="row justify-content-center">
        <div class="col-md-5">
          <div class="glass-card p-5 animate-fade-in">
            <div class="text-center mb-5">
              <div class="brand-logo mx-auto mb-4 bg-secondary-gradient"></div>
              <h2 class="fw-bold text-gradient">Créer un compte</h2>
              <p class="text-muted">Rejoignez la communauté EduFlow aujourd'hui</p>
            </div>

            <form (ngSubmit)="onSubmit()">
              <div class="mb-4">
                <label class="form-label small text-muted text-uppercase fw-bold">Nom complet</label>
                <input type="text" class="form-control form-control-premium" 
                       [(ngModel)]="user.name" name="name" 
                       placeholder="John Doe" required>
              </div>
              <div class="mb-4">
                <label class="form-label small text-muted text-uppercase fw-bold">Email</label>
                <input type="email" class="form-control form-control-premium" 
                       [(ngModel)]="user.email" name="email" 
                       placeholder="john@exemple.com" required>
              </div>
              <div class="mb-4">
                <label class="form-label small text-muted text-uppercase fw-bold">Mot de passe</label>
                <input type="password" class="form-control form-control-premium" 
                       [(ngModel)]="user.password" name="password" 
                       placeholder="••••••••" required>
              </div>
              
              <button type="submit" class="btn btn-premium w-100 py-3 mt-2" [disabled]="loading">
                <span *ngIf="loading" class="spinner-border spinner-border-sm me-2"></span>
                Créer mon compte
              </button>

              <div *ngIf="error" class="alert alert-danger border-0 bg-danger bg-opacity-10 text-danger mt-4 small">
                {{ error }}
              </div>
            </form>

            <div class="mt-5 text-center">
              <p class="text-muted mb-0">Déjà inscrit ?</p>
              <a routerLink="/login" class="text-primary text-decoration-none fw-bold">Se connecter</a>
            </div>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .brand-logo {
      width: 64px;
      height: 64px;
      background: linear-gradient(135deg, var(--secondary), var(--accent));
      border-radius: 16px;
      transform: rotate(-10deg);
    }
  `]
})
export class RegisterComponent {
  user = { name: '', email: '', password: '', role: 'ROLE_USER' };
  loading = false;
  error = '';

  constructor(private authService: AuthService, private router: Router) { }

  onSubmit() {
    this.loading = true;
    this.error = '';
    this.authService.register(this.user).subscribe({
      next: () => {
        this.loading = false;
        this.router.navigate(['/login']);
      },
      error: (err: any) => {
        this.error = "Erreur lors de l'inscription. L'email est peut-être déjà utilisé.";
        this.loading = false;
      }
    });
  }
}
