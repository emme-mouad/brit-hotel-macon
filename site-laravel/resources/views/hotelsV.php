<!DOCTYPE html>
<html lang="fr">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Nos hôtels – Brit Hotel</title>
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
                    <h1>Nos hôtels</h1>
                    <p><?php echo $lesHotels->count(); ?> hôtels Brit Hotel vous accueillent en France.</p>
                </div>
            </section>

            <div class="container">
                <div class="d-grid gap-4">
                    <?php
                    // Parcours de la liste des hôtels : une carte horizontale par hôtel
                    foreach ($lesHotels as $unHotel)
                    {
                    ?>
                        <div class="card bh-carte bh-carte-hotel">
                            <div class="row g-0">
                                <!-- Photos : le modèle Hotel contient la relation photos() -->
                                <!-- Un carrousel Bootstrap par hôtel, avec un id différent pour chaque hôtel -->
                                <div class="col-lg-4 bh-liste-colonne-photo">
                                    <div id="galerie<?php echo $unHotel->id; ?>" class="carousel slide bh-liste-photo" data-bs-interval="false">
                                        <!-- Un point par photo -->
                                        <div class="carousel-indicators">
                                            <?php
                                            $numero = 0;
                                            foreach ($unHotel->photos as $unePhoto)
                                            {
                                            ?>
                                                <button type="button" data-bs-target="#galerie<?php echo $unHotel->id; ?>" data-bs-slide-to="<?php echo $numero; ?>" class="<?php if ($numero == 0) { echo 'active'; } ?>"></button>
                                            <?php
                                                $numero++;
                                            }
                                            ?>
                                        </div>
                                        <div class="carousel-inner">
                                            <?php
                                            // La première photo est affichée en premier (classe active)
                                            $premiere = true;
                                            foreach ($unHotel->photos as $unePhoto)
                                            {
                                            ?>
                                                <div class="carousel-item <?php if ($premiere) { echo 'active'; } ?>">
                                                    <img src="images/<?php echo $unePhoto->nomfichier; ?>" class="d-block w-100" alt="<?php echo $unHotel->nom; ?>">
                                                </div>
                                            <?php
                                                $premiere = false;
                                            }
                                            ?>
                                        </div>
                                        <button class="carousel-control-prev" type="button" data-bs-target="#galerie<?php echo $unHotel->id; ?>" data-bs-slide="prev">
                                            <span class="carousel-control-prev-icon"></span>
                                        </button>
                                        <button class="carousel-control-next" type="button" data-bs-target="#galerie<?php echo $unHotel->id; ?>" data-bs-slide="next">
                                            <span class="carousel-control-next-icon"></span>
                                        </button>
                                    </div>
                                </div>

                                <!-- Nom, adresse, téléphone et nombre de chambres -->
                                <div class="col-lg-5 p-4">
                                    <h2 class="h5 mb-2"><?php echo $unHotel->nom; ?></h2>
                                    <p class="text-muted small mb-1">
                                        <i data-feather="map-pin"></i>
                                        <?php echo $unHotel->rue1; ?><?php if ($unHotel->rue2 != null) { echo ', ' . $unHotel->rue2; } ?>, <?php echo $unHotel->cp . ' ' . $unHotel->ville; ?>
                                    </p>
                                    <p class="text-muted small mb-3"><i data-feather="phone"></i> <?php echo $unHotel->telephone; ?></p>
                                    <span class="bh-badge"><i data-feather="key"></i> <?php echo $unHotel->chambres->count(); ?> chambres</span>
                                </div>

                                <!-- Équipements : le modèle Hotel contient la relation equipements() -->
                                <div class="col-lg-3 p-4 bh-liste-cote d-flex flex-column">
                                    <div class="text-muted small mb-2">Équipements</div>
                                    <div class="d-flex flex-wrap gap-2 mb-4">
                                        <?php
                                        foreach ($unHotel->equipements as $unEquipement)
                                        {
                                            echo('<img src="images/' . $unEquipement->logo . '" class="bh-equipement" alt="' . $unEquipement->libelle . '" title="' . $unEquipement->libelle . '"/>');
                                        }
                                        ?>
                                    </div>

                                    <!-- Lien vers la fiche complète de l'hôtel -->
                                    <a href="rechercher?cboHotel=<?php echo $unHotel->id; ?>" class="btn btn-primary mt-auto">Voir la fiche de l'hôtel</a>
                                </div>
                            </div>
                        </div>
                    <?php
                    }
                    ?>
                </div>
            </div>
        </main>
        <?php include('piedV.php'); ?>
    </body>
</html>
