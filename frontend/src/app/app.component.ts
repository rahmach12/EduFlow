
import { Component } from '@angular/core';
import { RouterOutlet, RouterLink, RouterLinkActive } from '@angular/router';
import { AuthService } from './services/auth.service';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [RouterOutlet, RouterLink, RouterLinkActive, CommonModule],
  template: `
    <nav class="navbar navbar-expand-lg navbar-dark nav-premium sticky-top mb-4">
      <div class="container">
        <a class="navbar-brand d-flex align-items-center" routerLink="/">
          <div class="brand-icon me-2"></div>
          <span class="fw-bold text-gradient">EduFlow</span>
        </a>
        
        <button class="navbar-toggler border-0" type="button" (click)="isMenuOpen = !isMenuOpen">
          <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" [class.show]="isMenuOpen">
          <ul class="navbar-nav ms-auto align-items-center">
            <li class="nav-item" *ngIf="!authService.isLoggedIn()">
              <a class="nav-link" routerLink="/login" routerLinkActive="active">Connexion</a>
            </li>
            <li class="nav-item" *ngIf="!authService.isLoggedIn()">
              <a class="nav-link btn-premium ms-lg-3" routerLink="/register">S'inscrire</a>
            </li>

            <ng-container *ngIf="authService.isLoggedIn()">
              <li class="nav-item" *ngIf="authService.getRole() === 'ROLE_USER'">
                <a class="nav-link px-3" routerLink="/etudiant" routerLinkActive="active">Mes Formations</a>
              </li>
              <li class="nav-item" *ngIf="authService.getRole() === 'ROLE_ADMIN'">
                <a class="nav-link px-3" routerLink="/admin" routerLinkActive="active">Administration</a>
              </li>
              
              <li class="nav-item ms-lg-4">
                <div class="d-flex align-items-center">
                  <span class="text-muted me-3 d-none d-lg-inline small">
                    {{ authService.getRole() === 'ROLE_ADMIN' ? 'Admin' : 'Étudiant' }}
                  </span>
                  <button class="btn btn-outline-danger btn-sm rounded-pill px-3" (click)="logout()">
                    Déconnexion
                  </button>
                </div>
              </li>
            </ng-container>
          </ul>
        </div>
      </div>
    </nav>
    <main class="animate-fade-in">
      <router-outlet></router-outlet>
    </main>
  `,
  styles: [`
    .brand-icon {
      width: 32px;
      height: 32px;
      background: linear-gradient(135deg, var(--primary), var(--secondary));
      border-radius: 8px;
    }
    .nav-link {
      font-weight: 500;
      color: var(--text-muted) !important;
      transition: color 0.3s ease;
    }
    .nav-link.active {
      color: var(--text) !important;
    }
    .nav-link:hover {
      color: var(--text) !important;
    }
  `]
})
export class AppComponent {
  isMenuOpen = false;

  constructor(public authService: AuthService) { }

  logout() {
    this.authService.logout();
  }
}
