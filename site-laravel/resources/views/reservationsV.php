<!DOCTYPE html>
<html lang="fr">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Mes réservations – Brit Hotel</title>
        <link rel="icon" href="<?php echo url('/'); ?>/favicon.ico">
        <!-- Bootstrap, jQuery et Feather (conseils du professeur) -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-1BmE4kWBq78iYhFldvKuhfTAU6auU8tT94WrHftjDbrCEXSU1oBoqyl2QvZ6jIW3" crossorigin="anonymous">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-ka7Sk0Gln4gmtz2MlQnikT1wXgYsOg+OMhuP+IlRH9sENBO0LRn5q+8nbTov4+1p" crossorigin="anonymous"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/feather-icons@4.28.0/dist/feather.min.js" integrity="sha384-uO3SXW5IuS1ZpFPKugNNWqTZRRglnUJK6UAZ/gxOX80nxEkN9NcGZTftn6RzhGWE" crossorigin="anonymous"></script>
        <!-- Polices (Google Fonts) et feuille de style du site -->
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@500;600;700&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="<?php echo url('/'); ?>/css/brithotel.css">
    </head>
    <body>
        <?php include('menuV.php'); ?>
        <main>
            <!-- En-tête de la page -->
            <section class="bh-entete">
                <div class="container">
                    <h1>Mes réservations</h1>
                    <p>Retrouvez tous vos séjours dans nos hôtels.</p>
                </div>
            </section>

            <div class="container">
                <?php
                // Message de confirmation envoyé par reservationCreer
                if (session('message'))
                {
                    echo('<div class="alert alert-success"><i data-feather="check-circle"></i> ' . session('message') . '</div>');
                }

                // Le client a-t-il des réservations ?
                if ($lesReservations->count() > 0)
                {
                    // Résumé : séjours à venir ou en cours (pas encore terminés) et total des nuits réservées
                    $nbSejoursAVenir = 0;
                    $nbNuitsTotal = 0;
                    foreach ($lesReservations as $uneReservation)
                    {
                        if (!$uneReservation->datefin->isPast())
                        {
                            $nbSejoursAVenir++;
                        }
                        $nbNuitsTotal = $nbNuitsTotal + (int) $uneReservation->datedebut->diffInDays($uneReservation->datefin);
                    }
                ?>
                    <!-- Résumé en trois tuiles -->
                    <div class="row g-3 mb-4">
                        <div class="col-md-4">
                            <div class="card bh-carte bh-tuile">
                                <div class="bh-icone-ronde"><i data-feather="list"></i></div>
                                <div>
                                    <div class="bh-chiffre"><?php echo $lesReservations->count(); ?></div>
                                    <div class="text-muted small">réservation<?php if ($lesReservations->count() > 1) { echo 's'; } ?></div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card bh-carte bh-tuile">
                                <div class="bh-icone-ronde"><i data-feather="calendar"></i></div>
                                <div>
                                    <div class="bh-chiffre"><?php echo $nbSejoursAVenir; ?></div>
                                    <div class="text-muted small">séjour<?php if ($nbSejoursAVenir > 1) { echo 's'; } ?> à venir ou en cours</div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card bh-carte bh-tuile">
                                <div class="bh-icone-ronde"><i data-feather="moon"></i></div>
                                <div>
                                    <div class="bh-chiffre"><?php echo $nbNuitsTotal; ?></div>
                                    <div class="text-muted small">nuit<?php if ($nbNuitsTotal > 1) { echo 's'; } ?> réservée<?php if ($nbNuitsTotal > 1) { echo 's'; } ?></div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Tableau des réservations : hôtel, séjour, chambres, statut -->
                    <div class="card bh-carte">
                        <div class="table-responsive">
                            <table class="table align-middle mb-0 bh-tableau">
                                <thead>
                                    <tr><th class="ps-4">Hôtel</th><th>Séjour</th><th>Chambres</th><th>Statut</th><th class="pe-4 text-end">N°</th></tr>
                                </thead>
                                <tbody>
                                    <?php
                                    // Parcours de $lesReservations : une ligne par réservation
                                    foreach ($lesReservations as $uneReservation)
                                    {
                                        // Dates en français (Carbon) et nombre de nuits
                                        $deb = $uneReservation->datedebut->locale('fr');
                                        $fin = $uneReservation->datefin->locale('fr');
                                        $nbNuits = (int) $deb->diffInDays($fin);
                                    ?>
                                        <tr>
                                            <!-- Hôtel : première photo, nom et ville -->
                                            <td class="ps-4">
                                                <div class="d-flex align-items-center gap-3">
                                                    <?php
                                                    if ($uneReservation->hotel->photos->count() > 0)
                                                    {
                                                        echo('<img src="images/' . $uneReservation->hotel->photos->first()->nomfichier . '" class="bh-miniature" alt=""/>');
                                                    }
                                                    ?>
                                                    <div>
                                                        <div class="fw-semibold"><?php echo $uneReservation->hotel->nom; ?></div>
                                                        <div class="text-muted small"><?php echo $uneReservation->hotel->ville; ?></div>
                                                    </div>
                                                </div>
                                            </td>

                                            <!-- Séjour : « 24 → 27 nov. 2026 » (même mois) ou « 28 nov. → 2 déc. 2026 » -->
                                            <td>
                                                <div class="fw-semibold">
                                                    <?php
                                                    if ($deb->format('Y-m') == $fin->format('Y-m'))
                                                    {
                                                        echo($deb->isoFormat('D') . ' → ' . $fin->isoFormat('D MMM YYYY'));
                                                    }
                                                    else
                                                    {
                                                        echo($deb->isoFormat('D MMM') . ' → ' . $fin->isoFormat('D MMM YYYY'));
                                                    }
                                                    ?>
                                                </div>
                                                <div class="text-muted small"><?php echo $nbNuits; ?> nuit<?php if ($nbNuits > 1) { echo 's'; } ?></div>
                                            </td>

                                            <!-- Numéros des chambres de la réservation -->
                                            <td>
                                                <div class="bh-liste-chambres">
                                                    <?php
                                                    foreach ($uneReservation->chambres as $uneChambre)
                                                    {
                                                        echo('<span class="bh-chambre"><i data-feather="key"></i> ' . $uneChambre->numero . '</span>');
                                                    }
                                                    ?>
                                                </div>
                                            </td>

                                            <!-- Statut du séjour selon les dates : terminé, en cours ou à venir -->
                                            <td>
                                                <?php
                                                if ($uneReservation->datefin->isPast())
                                                {
                                                    echo('<span class="bh-statut bh-statut-terminee">Terminée</span>');
                                                }
                                                else if ($uneReservation->datedebut->isPast())
                                                {
                                                    echo('<span class="bh-statut bh-statut-encours">En cours</span>');
                                                }
                                                else
                                                {
                                                    echo('<span class="bh-statut bh-statut-avenir">À venir</span>');
                                                }
                                                ?>
                                            </td>

                                            <td class="pe-4 text-end text-muted small"><?php echo $uneReservation->id; ?></td>
                                        </tr>
                                    <?php
                                    }
                                    ?>
                                </tbody>
                            </table>
                        </div>
                    </div>
                <?php
                }
                else
                {
                ?>
                    <!-- Aucune réservation pour ce client -->
                    <div class="card bh-carte p-5 text-center">
                        <div class="bh-icone-ronde mx-auto mb-3"><i data-feather="calendar"></i></div>
                        <h2 class="h5">Vous n'avez aucune réservation.</h2>
                        <p class="text-muted">Choisissez un hôtel et vos dates pour réserver votre premier séjour.</p>
                        <div><a class="btn btn-primary" href="reservation">Réserver une chambre</a></div>
                    </div>
                <?php
                }
                ?>
            </div>
        </main>
        <?php include('piedV.php'); ?>
    </body>
</html>
