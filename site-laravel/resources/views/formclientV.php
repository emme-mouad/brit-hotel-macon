<!DOCTYPE html>
<html lang="fr">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Créer un compte – Brit Hotel</title>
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
        <main class="d-flex align-items-center py-5">
            <div class="container">
                <div class="card bh-carte mx-auto" style="max-width: 920px;">
                    <div class="row g-0">
                        <!-- Photo d'un hôtel à côté du formulaire (cachée sur téléphone) -->
                        <div class="col-md-5 d-none d-md-block bh-photo-formulaire" style="background-image: url('<?php echo url('/'); ?>/images/25.jpg');"></div>

                        <div class="col-md-7 p-4 p-lg-5">
                            <h1 class="h3 mb-1">Créer un compte client</h1>
                            <p class="text-muted mb-4">Votre compte vous permet de réserver vos chambres en ligne.</p>
                            <?php
                            // Message si l'adresse mail est déjà utilisée
                            if (isset($erreur))
                            {
                                echo('<div class="alert alert-danger">' . $erreur . '</div>');
                            }
                            ?>
                            <!-- Formulaire envoyé en POST à la route /client -->
                            <form action="client" method="POST" class="vstack gap-3">
                                <input type="hidden" name="_token" value="<?php echo csrf_token() ?>" />
                                <div>
                                    <label for="txtNom" class="form-label">Nom</label>
                                    <input type="text" id="txtNom" name="txtNom" required maxlength="30" class="form-control" placeholder="Votre nom">
                                </div>
                                <div>
                                    <label for="txtMail" class="form-label">Compte (adresse mail)</label>
                                    <input type="email" id="txtMail" name="txtMail" required maxlength="30" class="form-control" placeholder="nom@exemple.fr">
                                </div>
                                <div>
                                    <label for="txtMotpasse" class="form-label">Mot de passe</label>
                                    <input type="password" id="txtMotpasse" name="txtMotpasse" required minlength="8" maxlength="30" class="form-control">
                                    <div class="form-text">8 caractères minimum.</div>
                                </div>
                                <button type="submit" class="btn btn-primary btn-lg">Créer mon compte</button>
                            </form>
                            <p class="text-muted text-center mt-4 mb-0">Déjà un compte ? <a href="connexion">Se connecter</a></p>
                        </div>
                    </div>
                </div>
            </div>
        </main>
        <?php include('piedV.php'); ?>
    </body>
</html>
