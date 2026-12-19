<!DOCTYPE html>
<html lang="fr">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Réserver – Brit Hotel</title>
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
                    <h1>Réserver</h1>
                    <p>Choisissez un hôtel et vos dates, puis une ou plusieurs chambres disponibles.</p>
                </div>
            </section>

            <div class="container">
                <?php
                // Message envoyé par reservationCreer si aucune chambre n'est cochée
                if (session('erreur'))
                {
                    echo('<div class="alert alert-danger"><i data-feather="alert-circle"></i> ' . session('erreur') . '</div>');
                }
                ?>

                <!-- Étape 1 – 1er formulaire en GET : choix de l'hôtel et des dates -->
                <div class="card bh-carte p-3 p-md-4 mb-4">
                    <h2 class="h5 mb-3"><span class="bh-badge me-2">1</span> Hôtel et dates du séjour</h2>
                    <form method="GET" action="reservation" class="row g-3 align-items-end">
                        <div class="col-lg-4">
                            <label for="cboHotel" class="form-label">Hôtel</label>
                            <select name="cboHotel" id="cboHotel" class="form-select">
                            <?php
                            // Une option par hôtel ; "selected" sur l'hôtel déjà choisi
                            foreach ($lesHotels as $unHotel)
                            {
                                if ($leHotelSelect != null && $leHotelSelect->id == $unHotel->id)
                                {
                                    echo('<option value="' . $unHotel->id . '" selected>' . $unHotel->nom . '</option>');
                                }
                                else
                                {
                                    echo('<option value="' . $unHotel->id . '">' . $unHotel->nom . '</option>');
                                }
                            }
                            ?>
                            </select>
                        </div>
                        <div class="col-sm-6 col-lg-3">
                            <label for="txtDateDebut" class="form-label">Arrivée</label>
                            <input type="date" id="txtDateDebut" name="txtDateDebut" class="form-control" required min="<?php echo date('Y-m-d'); ?>" value="<?php if ($deb != null) { echo $deb->format('Y-m-d'); } ?>" />
                        </div>
                        <div class="col-sm-6 col-lg-3">
                            <label for="txtDateFin" class="form-label">Départ</label>
                            <input type="date" id="txtDateFin" name="txtDateFin" class="form-control" required min="<?php echo date('Y-m-d'); ?>" value="<?php if ($fin != null) { echo $fin->format('Y-m-d'); } ?>" />
                        </div>
                        <div class="col-lg-2 d-grid">
                            <button type="submit" name="btnChercher" value="Voir les chambres disponibles" class="btn btn-primary bh-btn-champ"><i data-feather="search"></i> Rechercher</button>
                        </div>
                    </form>
                    <?php
                    // Dates incohérentes : pas de recherche de chambres
                    if ($deb != null && $fin <= $deb)
                    {
                        echo('<div class="alert alert-warning mt-3 mb-0">La date de fin doit être après la date de début.</div>');
                    }
                    ?>
                </div>

                <?php
                // Aucune chambre libre dans cet hôtel pour ces dates : pas de 2ème formulaire
                if ($lesChambresDispos != null && $lesChambresDispos->count() == 0)
                {
                    echo('<div class="alert alert-warning"><i data-feather="info"></i> Aucune chambre disponible dans cet hôtel pour ces dates. Essayez d\'autres dates ou un autre hôtel.</div>');
                }
                // Étape 2 – 2ème formulaire en POST : choix des chambres disponibles
                else if ($lesChambresDispos != null)
                {
                    // Nombre de chambres disponibles et nombre de nuits, pour le récapitulatif
                    $nbChambres = $lesChambresDispos->count();
                    $nbNuits = (int) $deb->diffInDays($fin);
                ?>
                    <div class="card bh-carte p-3 p-md-4">
                        <form method="POST" action="reservation">
                            <input type="hidden" name="_token" value="<?php echo csrf_token() ?>" />
                            <!-- Mémoire des sélections du 1er formulaire -->
                            <input type="hidden" name="hotel_id" value="<?php echo $leHotelSelect->id; ?>" />
                            <input type="hidden" name="datedebut" value="<?php echo $deb->format('Y-m-d'); ?>" />
                            <input type="hidden" name="datefin" value="<?php echo $fin->format('Y-m-d'); ?>" />

                            <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
                                <h2 class="h5 mb-0"><span class="bh-badge me-2">2</span> <?php echo $nbChambres; ?> <?php if ($nbChambres > 1) { echo 'chambres disponibles'; } else { echo 'chambre disponible'; } ?></h2>
                                <span class="text-muted small">
                                    <i data-feather="map-pin"></i> <?php echo $leHotelSelect->nom; ?>
                                    &nbsp;·&nbsp; du <?php echo $deb->format('d/m/Y'); ?> au <?php echo $fin->format('d/m/Y'); ?>
                                    &nbsp;·&nbsp; <?php echo $nbNuits; ?> <?php if ($nbNuits > 1) { echo 'nuits'; } else { echo 'nuit'; } ?>
                                </span>
                            </div>

                            <!-- Une case à cocher par chambre disponible, affichée comme un bouton -->
                            <div class="bh-chambres mb-4">
                                <?php
                                foreach ($lesChambresDispos as $uneChambre)
                                {
                                ?>
                                    <div>
                                        <input type="checkbox" class="btn-check" name="chkChambres[]" id="chambre<?php echo $uneChambre->id; ?>" value="<?php echo $uneChambre->id; ?>" autocomplete="off">
                                        <label class="btn btn-outline-primary" for="chambre<?php echo $uneChambre->id; ?>">Chambre <?php echo $uneChambre->numero; ?></label>
                                    </div>
                                <?php
                                }
                                ?>
                            </div>
                            <button type="submit" name="btnReserver" value="Réserver" class="btn btn-primary btn-lg px-4"><i data-feather="check"></i> Réserver</button>
                        </form>
                    </div>
                <?php
                }
                ?>
            </div>
        </main>
        <?php include('piedV.php'); ?>
    </body>
</html>
