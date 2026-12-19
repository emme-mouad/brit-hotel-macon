<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use App\Models\Client;

class clientC extends Controller
{
    // US3 (DevA) : formulaire de création de compte
    public function clientSaisir()
    {
        // Ouverture de la vue du formulaire
        return view('formclientV');
    }

    // US3 (DevA) : enregistrement du nouveau client
    public function clientCreer(Request $request)
    {
        // Une adresse mail ne peut servir qu'à un seul compte (la connexion se fait avec le mail)
        if (Client::where('mail', $request->input('txtMail'))->first() != null)
        {
            return view('formclientV', ['erreur' => 'Un compte existe déjà avec cette adresse mail.']);
        }

        // Nouveau client valorisé avec les données du formulaire
        $leClient = new Client();
        $leClient->nom = $request->input('txtNom');
        $leClient->mail = $request->input('txtMail');

        // Mot de passe haché avant l'enregistrement
        $leClient->motpasse = Hash::make($request->input('txtMotpasse'));
        $leClient->save();

        // Amélioration ergonomique des conseils : le client est connecté directement
        session(['client' => $leClient]);

        // Retour à la page d'accueil
        return redirect()->route('index');
    }

    // US4 (DevB) : formulaire de connexion
    public function connexionSaisir()
    {
        // Ouverture de la vue du formulaire
        return view('formconnexionV');
    }

    // US4 (DevB) : vérification du mail et du mot de passe
    public function connexionExecuter(Request $request)
    {
        // Récupération du client qui veut se connecter, avec son mail
        $leClient = Client::where('mail', $request->input('txtMail'))->first();

        // Si ce client existe et que le mot de passe correspond à l'empreinte stockée
        if ($leClient && Hash::check($request->input('txtMotpasse'), $leClient->motpasse))
        {
            // Mémorisation du client dans la variable session 'client', puis retour à l'accueil
            session(['client' => $leClient]);
            return redirect()->route('index');
        }

        // Sinon : retour au formulaire avec un message d'erreur
        return view('formconnexionV', ['erreur' => 'Adresse mail ou mot de passe incorrect.']);
    }

    // US4 (DevB) : déconnexion
    public function deconnexion()
    {
        // Variable session remise à null, puis retour à l'accueil
        session(['client' => null]);
        return redirect()->route('index');
    }
}