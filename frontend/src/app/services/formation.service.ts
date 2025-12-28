
import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable, map } from 'rxjs';

@Injectable({
    providedIn: 'root'
})
export class FormationService {
    private apiUrl = 'http://localhost:8080/api/formations';

    constructor(private http: HttpClient) { }

    getAllFormations(): Observable<any[]> {
        return this.http.get<any>(this.apiUrl).pipe(
            map(res => res.data)
        );
    }

    getFormationById(id: number): Observable<any> {
        return this.http.get<any>(`${this.apiUrl}/${id}`).pipe(
            map(res => res.data)
        );
    }

    createFormation(formation: any): Observable<any> {
        return this.http.post<any>(this.apiUrl, formation).pipe(
            map(res => res.data)
        );
    }

    updateFormation(id: number, formation: any): Observable<any> {
        return this.http.put<any>(`${this.apiUrl}/${id}`, formation).pipe(
            map(res => res.data)
        );
    }

    deleteFormation(id: number): Observable<void> {
        return this.http.delete<any>(`${this.apiUrl}/${id}`).pipe(
            map(res => res.data)
        );
    }
}
