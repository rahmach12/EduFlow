
import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable, map } from 'rxjs';

@Injectable({
    providedIn: 'root'
})
export class PaymentService {
    private apiUrl = 'http://localhost:8080/api/payments';

    constructor(private http: HttpClient) { }

    processPayment(payment: any): Observable<any> {
        return this.http.post<any>(this.apiUrl, payment).pipe(
            map(res => res.data)
        );
    }

    getMyPayments(): Observable<any[]> {
        return this.http.get<any>(`${this.apiUrl}/my`).pipe(
            map(res => res.data)
        );
    }

    getAllPayments(): Observable<any[]> {
        return this.http.get<any>(this.apiUrl).pipe(
            map(res => res.data)
        );
    }
}
