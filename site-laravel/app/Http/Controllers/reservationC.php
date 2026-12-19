<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Hotel;
use App\Models\Reservation;

use App\Models\Chambre;
use Illuminate\Support\Facades\DB;
use Carbon\Carbon;

class reservationC extends Controller
{
    // US5 (DevA) : formulaire de réservation
    public function reservationSaisir(Request $request)
    {
        // Réservation réservée aux clients connectés
        if (!session('client'))
        {
            return redirect()->route('connexion');
        }

        // Tous les hôtels pour alimenter la liste déroulante
        $lesHotels = Hotel::all();

        // Si un hôtel a été choisi : récupération de l'hôtel sélectionné
        $leHotelSelect = null;
        if (isset($request->cboHotel))
        {
            $leHotelSelect = Hotel::where('id', $request->cboHotel)->first();
        }

        // Si les deux dates ont été saisies : récupération dans $deb et $fin
        $deb = null;
        $fin = null;
        if (isset($request->txtDateDebut) && isset($request->txtDateFin))
        {
            $deb = Carbon::parse($request->txtDateDebut);
            $fin = Carbon::parse($request->txtDateFin);
        }

        // Hôtel et dates choisis (fin après début) : chambres de l'hôtel disponibles entre $deb et $fin
        $lesChambresDispos = null;
        if ($leHotelSelect != null && $deb != null && $fin > $deb)
        {
            $hotel_id = $leHotelSelect->id;
            $lesChambresDispos = Chambre::where('hotel_id', $hotel_id)->whereNotIn('id', function ($query) use ($deb, $fin, $hotel_id) {
                    $query->select('chambre_reservation.chambre_id')
                        ->from('reservations')
                        ->join('chambre_reservation', 'reservations.id', '=', 'chambre_reservation.reservation_id')
                        ->where('reservations.hotel_id', '=', $hotel_id)
                        ->where('reservations.datedebut', '<', $fin)
                        ->where('reservations.datefin', '>', $deb);
                })
                ->get();
        }

        // Ouverture de la vue avec $lesHotels, $leHotelSelect, $lesChambresDispos, $deb et $fin
        return view('formreservationV', ['lesHotels' => $lesHotels, 'leHotelSelect' => $leHotelSelect,
            'lesChambresDispos' => $lesChambresDispos, 'deb' => $deb, 'fin' => $fin]);
    }

    // US5 (DevA) : enregistrement de la réservation
    public function reservationCreer(Request $request)
    {
        // Réservation réservée aux clients connectés
        if (!session('client'))
        {
            return redirect()->route('connexion');
        }

        // Au moins une chambre doit être cochée : sinon retour au formulaire avec un message
        $chambre_ids = $request->input('chkChambres');
        if ($chambre_ids == null)
        {
            return redirect()->back()->with('erreur', 'Veuillez choisir au moins une chambre.');
        }

        // Nouvelle réservation valorisée avec le formulaire et le client connecté
        $uneReservation = new Reservation();
        $uneReservation->hotel_id = $request->input('hotel_id');
        $uneReservation->datedebut = $request->input('datedebut');
        $uneReservation->datefin = $request->input('datefin');
        $uneReservation->client_id = session('client')->id;
        $uneReservation->save();

        // Dernier id de réservation généré par le SGBD
        $lastid = DB::getPdo()->lastInsertId();
        $uneReservation->id = $lastid;

        // Rattachement des chambres cochées à la nouvelle réservation
        $uneReservation->chambres()->attach($chambre_ids);

        // Redirection vers la liste des réservations, avec un message de confirmation
        // (après un rafraîchissement de la page, la réservation n'est pas enregistrée une 2e fois)
        return redirect()->route('reservations')->with('message', 'Votre réservation n°' . $uneReservation->id . ' est enregistrée.');
    }

    // US6 (DevB) : liste des réservations du client connecté
    public function reservationsLister()
    {
        // Si le client n'est pas connecté : redirection vers la connexion
        if (!session('client'))
        {
            return redirect()->route('connexion');
        }

        // Récupération des réservations du client connecté
        $lesReservations = Reservation::where('client_id', session('client')->id)->get();

        // Ouverture de la vue avec $lesReservations
        return view('reservationsV', ['lesReservations' => $lesReservations]);
    }
}