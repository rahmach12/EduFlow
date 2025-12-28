
import { Routes } from '@angular/router';
import { LoginComponent } from './auth/login.component';
import { RegisterComponent } from './auth/register.component';
import { StudentDashboardComponent } from './dashboard/student-dashboard.component';
import { AdminDashboardComponent } from './dashboard/admin-dashboard.component';
import { authGuard } from './core/guards/auth.guard';

export const routes: Routes = [
    { path: 'login', component: LoginComponent },
    { path: 'register', component: RegisterComponent },
    {
        path: 'etudiant',
        component: StudentDashboardComponent,
        canActivate: [authGuard],
        data: { role: 'ROLE_USER' }
    },
    {
        path: 'admin',
        component: AdminDashboardComponent,
        canActivate: [authGuard],
        data: { role: 'ROLE_ADMIN' }
    },
    { path: '', redirectTo: '/login', pathMatch: 'full' }
];
