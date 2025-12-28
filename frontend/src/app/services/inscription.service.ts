
import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable, map } from 'rxjs';

@Injectable({
    providedIn: 'root'
})
export class InscriptionService {
    private apiUrl = 'http://localhost:8080/api/inscriptions';

    constructor(private http: HttpClient) { }

    inscrire(formationId: number): Observable<any> {
        // Le backend récupère automatiquement l'etudiantId depuis le header loggedInUserId
        return this.http.post<any>(this.apiUrl, { formationId }).pipe(
            map(res => res.data)
        );
    }

    getMyInscriptions(): Observable<any[]> {
        return this.http.get<any>(`${this.apiUrl}/my`).pipe(
            map(res => res.data)
        );
    }

    getAllInscriptions(): Observable<any[]> {
        return this.http.get<any>(this.apiUrl).pipe(
            map(res => res.data)
        );
    }

    getInscriptionById(id: number): Observable<any> {
        return this.http.get<any>(`${this.apiUrl}/${id}`).pipe(
            map(res => res.data)
        );
    }

    deleteInscription(id: number): Observable<void> {
        return this.http.delete<any>(`${this.apiUrl}/${id}`).pipe(
            map(res => res.data)
        );
    }
}
