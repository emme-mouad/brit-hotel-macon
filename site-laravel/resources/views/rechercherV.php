<!DOCTYPE html>
<html lang="fr">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Rechercher un hôtel – Brit Hotel</title>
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
                    <h1>Rechercher un hôtel</h1>
                    <p>Choisissez un hôtel dans la liste pour découvrir sa fiche complète.</p>
                </div>
            </section>

            <div class="container">
                <!-- Formulaire en GET : le choix revient sur la même route /rechercher -->
                <div class="card bh-carte p-3 p-md-4 mb-4">
                    <form method="GET" action="rechercher" class="row g-2 align-items-end">
                        <div class="col-md-8 col-lg-9">
                            <label for="cboHotel" class="form-label fw-semibold">Sélectionner un hôtel</label>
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
                        <div class="col-md-4 col-lg-3 d-grid">
                            <button type="submit" name="btnAfficher" value="Afficher" class="btn btn-primary bh-btn-champ"><i data-feather="search"></i> Afficher</button>
                        </div>
                    </form>
                </div>

                <?php
                // Fiche complète de l'hôtel choisi
                if ($leHotelSelect != null)
                {
                ?>
                    <div class="row g-4">
                        <!-- Photos de l'hôtel, dans un carrousel Bootstrap -->
                        <div class="col-lg-7">
                            <div id="galerie" class="carousel slide bh-carte bh-galerie" data-bs-ride="carousel">
                                <div class="carousel-inner">
                                    <?php
                                    // La première photo est affichée en premier (classe active)
                                    $premiere = true;
                                    foreach ($leHotelSelect->photos as $unePhoto)
                                    {
                                    ?>
                                        <div class="carousel-item <?php if ($premiere) { echo 'active'; } ?>">
                                            <img src="images/<?php echo $unePhoto->nomfichier; ?>" class="d-block w-100" alt="<?php echo $leHotelSelect->nom; ?>">
                                        </div>
                                    <?php
                                        $premiere = false;
                                    }
                                    ?>
                                </div>
                                <button class="carousel-control-prev" type="button" data-bs-target="#galerie" data-bs-slide="prev">
                                    <span class="carousel-control-prev-icon"></span>
                                </button>
                                <button class="carousel-control-next" type="button" data-bs-target="#galerie" data-bs-slide="next">
                                    <span class="carousel-control-next-icon"></span>
                                </button>
                            </div>
                        </div>

                        <!-- Nom, adresse, téléphone, prix et description courte -->
                        <div class="col-lg-5">
                            <div class="card bh-carte h-100 p-4">
                                <h2 class="h3 mb-3">Hôtel <?php echo $leHotelSelect->nom; ?></h2>
                                <p class="mb-2">
                                    <i data-feather="map-pin" class="text-primary"></i>
                                    <?php echo $leHotelSelect->rue1; ?><?php if ($leHotelSelect->rue2 != null) { echo ', ' . $leHotelSelect->rue2; } ?>, <?php echo $leHotelSelect->cp . ' ' . $leHotelSelect->ville; ?>
                                </p>
                                <p class="mb-4"><i data-feather="phone" class="text-primary"></i> <?php echo $leHotelSelect->telephone; ?></p>
                                <div class="text-muted small">Prix</div>
                                <div class="bh-prix mb-3"><?php echo $leHotelSelect->prix; ?> €</div>
                                <p class="fw-semibold mb-4"><?php echo $leHotelSelect->descourt; ?></p>
                                <?php
                                // Lien vers la réservation (ou vers la connexion si le client n'est pas connecté)
                                if (session('client'))
                                {
                                    echo('<a class="btn btn-primary btn-lg mt-auto" href="reservation?cboHotel=' . $leHotelSelect->id . '">Réserver dans cet hôtel</a>');
                                }
                                else
                                {
                                    echo('<a class="btn btn-outline-primary btn-lg mt-auto" href="connexion">Se connecter pour réserver</a>');
                                }
                                ?>
                            </div>
                        </div>

                        <!-- Description longue -->
                        <div class="col-lg-7">
                            <div class="card bh-carte h-100 p-4">
                                <h3 class="h5 mb-3">Description</h3>
                                <p class="mb-0"><?php echo $leHotelSelect->deslong; ?></p>
                            </div>
                        </div>

                        <!-- Équipements : logo et libellé -->
                        <div class="col-lg-5">
                            <div class="card bh-carte h-100 p-4">
                                <h3 class="h5 mb-3">Équipements</h3>
                                <div class="row row-cols-2 g-2">
                                    <?php
                                    foreach ($leHotelSelect->equipements as $unEquipement)
                                    {
                                        echo('<div class="col"><div class="bh-equipement-liste"><img src="images/' . $unEquipement->logo . '" class="bh-equipement" alt=""/> ' . $unEquipement->libelle . '</div></div>');
                                    }
                                    ?>
                                </div>
                            </div>
                        </div>
                    </div>
                <?php
                }
                ?>
            </div>
        </main>
        <?php include('piedV.php'); ?>
    </body>
</html>
