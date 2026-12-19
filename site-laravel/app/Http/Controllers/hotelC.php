<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Hotel;

class hotelC extends Controller
{
    // Page d'accueil du site
    public function index()
    {
        return view('indexV');
    }

    // US1 (DevA) : liste de tous les hôtels
    public function hotels()
    {
        // Récupération de la liste complète des hôtels
        $lesHotels = Hotel::all();

        // Ouverture de la vue avec $lesHotels
        return view('hotelsV', ['lesHotels' => $lesHotels]);
    }

    // US2 (DevB) : fiche d'un hôtel choisi dans la liste déroulante
    public function rechercher(Request $request)
    {
        // Liste des hôtels pour alimenter la liste déroulante cboHotel
        $lesHotels = Hotel::all();

        // Si un hôtel a été choisi : récupération de cet hôtel
        $leHotelSelect = null;
        if (isset($request->cboHotel))
        {
            $leHotelSelect = Hotel::where('id', $request->cboHotel)->first();
        }

        // Ouverture de la vue avec la liste et l'hôtel choisi
        return view('rechercherV', ['lesHotels' => $lesHotels, 'leHotelSelect' => $leHotelSelect]);
    }
}