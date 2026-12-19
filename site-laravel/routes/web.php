<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\hotelC;
use App\Http\Controllers\clientC;
use App\Http\Controllers\reservationC;

// Page d'accueil
Route::get('/', [hotelC::class, 'index'])->name('index');

// US1 (DevA) : liste de tous les hôtels
Route::get('/hotels', [hotelC::class, 'hotels'])->name('hotels');

// US2 (DevB) : fiche d'un hôtel choisi dans la liste déroulante
Route::get('/rechercher', [hotelC::class, 'rechercher'])->name('rechercher');

// US3 (DevA) : création d'un compte client
Route::get('/client', [clientC::class, 'clientSaisir'])->name('client');
Route::post('/client', [clientC::class, 'clientCreer']);

// US4 (DevB) : connexion et déconnexion
Route::get('/connexion', [clientC::class, 'connexionSaisir'])->name('connexion');
Route::post('/connexion', [clientC::class, 'connexionExecuter']);
Route::get('/deconnexion', [clientC::class, 'deconnexion'])->name('deconnexion');

// US5 (DevA) : réservation
Route::get('/reservation', [reservationC::class, 'reservationSaisir'])->name('reservation');
Route::post('/reservation', [reservationC::class, 'reservationCreer']);

// US6 (DevB) : mes réservations
Route::get('/reservations', [reservationC::class, 'reservationsLister'])->name('reservations');