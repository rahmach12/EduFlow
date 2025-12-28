
import { Component } from '@angular/core';
import { AuthService } from '../services/auth.service';
import { Router, RouterLink } from '@angular/router'; // Angular Router import
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-login',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterLink],
  template: `
    <div class="container pb-5">
      <div class="row justify-content-center">
        <div class="col-md-5">
          <div class="glass-card p-5 animate-fade-in">
            <div class="text-center mb-5">
              <div class="brand-logo mx-auto mb-4"></div>
              <h2 class="fw-bold text-gradient">Content de vous revoir</h2>
              <p class="text-muted">Connectez-vous pour continuer sur EduFlow</p>
            </div>

            <form (ngSubmit)="onSubmit()">
              <div class="mb-4">
                <label class="form-label small text-muted text-uppercase fw-bold">Email</label>
                <input type="email" class="form-control form-control-premium" 
                       [(ngModel)]="credentials.email" name="email" 
                       placeholder="nom@exemple.com" required>
              </div>
              <div class="mb-4">
                <label class="form-label small text-muted text-uppercase fw-bold">Mot de passe</label>
                <input type="password" class="form-control form-control-premium" 
                       [(ngModel)]="credentials.password" name="password" 
                       placeholder="••••••••" required>
              </div>
              
              <button type="submit" class="btn btn-premium w-100 py-3 mt-2" [disabled]="loading">
                <span *ngIf="loading" class="spinner-border spinner-border-sm me-2"></span>
                Se connecter
              </button>

              <div *ngIf="error" class="alert alert-danger border-0 bg-danger bg-opacity-10 text-danger mt-4 small animate-fade-in">
                {{ error }}
              </div>
            </form>

            <div class="mt-5 text-center">
              <p class="text-muted mb-0">Pas encore de compte ?</p>
              <a routerLink="/register" class="text-primary text-decoration-none fw-bold">S'inscrire gratuitement</a>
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
      background: linear-gradient(135deg, var(--primary), var(--secondary));
      border-radius: 16px;
      transform: rotate(10deg);
    }
  `]
})
export class LoginComponent {
  credentials = { email: '', password: '' };
  loading = false;
  error = '';

  constructor(private authService: AuthService, private router: Router) { }

  onSubmit() {
    this.loading = true;
    this.error = '';
    this.authService.login(this.credentials).subscribe({
      next: (res: any) => {
        if (res.role === 'ROLE_ADMIN') this.router.navigate(['/admin']);
        else this.router.navigate(['/etudiant']);
      },
      error: (err: any) => {
        this.error = "Identifiants incorrects. Veuillez réessayer.";
        this.loading = false;
      }
    });
  }
}
