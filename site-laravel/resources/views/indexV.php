<!DOCTYPE html>
<html lang="fr">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Brit Hotel – Souriez, c'est un Brit Hotel</title>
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
            <!-- Grande photo d'accueil avec le slogan -->
            <section class="bh-hero" style="background-image: url('<?php echo url('/'); ?>/images/21.jpg');">
                <div class="container py-5">
                    <h1 class="mb-3">Souriez,<br>c'est un Brit Hotel</h1>
                    <p class="lead mb-4">Découvrez nos hôtels, créez votre compte client et réservez vos chambres en ligne, en quelques clics.</p>
                    <div class="d-flex flex-wrap gap-2">
                        <a class="btn btn-primary btn-lg px-4" href="<?php echo url('/'); ?>/hotels"><i data-feather="map-pin"></i> Voir nos hôtels</a>
                        <a class="btn btn-light btn-lg px-4" href="<?php echo url('/'); ?>/rechercher"><i data-feather="search"></i> Rechercher un hôtel</a>
                    </div>
                </div>
            </section>

            <!-- Points forts du réseau -->
            <section class="container py-5">
                <div class="row g-4">
                    <div class="col-md-4">
                        <div class="bh-icone-ronde mb-3"><i data-feather="wifi"></i></div>
                        <h2 class="h5">Wi-Fi dans tous nos hôtels</h2>
                        <p class="text-muted mb-0">Restez connecté pendant tout votre séjour, pour le travail comme pour les loisirs.</p>
                    </div>
                    <div class="col-md-4">
                        <div class="bh-icone-ronde mb-3"><i data-feather="coffee"></i></div>
                        <h2 class="h5">Petit-déjeuner</h2>
                        <p class="text-muted mb-0">Un petit-déjeuner pour bien commencer la journée, dans chacun de nos hôtels.</p>
                    </div>
                    <div class="col-md-4">
                        <div class="bh-icone-ronde mb-3"><i data-feather="calendar"></i></div>
                        <h2 class="h5">Réservation en ligne</h2>
                        <p class="text-muted mb-0">Choisissez votre hôtel, vos dates et vos chambres directement sur le site.</p>
                    </div>
                </div>
            </section>

            <!-- Invitation à réserver (ou à créer un compte si le client n'est pas connecté) -->
            <section class="container">
                <div class="bh-carte p-4 p-md-5 d-md-flex align-items-center justify-content-between gap-4">
                    <div class="mb-3 mb-md-0">
                        <h2 class="h3 mb-2">Prêt à réserver votre séjour ?</h2>
                        <p class="text-muted mb-0">Comparez nos hôtels, puis réservez une ou plusieurs chambres disponibles.</p>
                    </div>
                    <div class="d-flex flex-wrap gap-2 flex-shrink-0">
                        <?php
                        if (session('client'))
                        {
                        ?>
                            <a class="btn btn-primary btn-lg px-4" href="<?php echo url('/'); ?>/reservation"><i data-feather="calendar"></i> Réserver</a>
                        <?php
                        }
                        else
                        {
                        ?>
                            <a class="btn btn-primary btn-lg px-4" href="<?php echo url('/'); ?>/client">Créer un compte</a>
                            <a class="btn btn-outline-primary btn-lg px-4" href="<?php echo url('/'); ?>/connexion">Se connecter</a>
                        <?php
                        }
                        ?>
                    </div>
                </div>
            </section>
        </main>
        <?php include('piedV.php'); ?>
    </body>
</html>
