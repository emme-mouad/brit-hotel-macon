<!-- Pied de page commun à toutes les pages -->
<footer class="bh-pied">
    <div class="container py-5">
        <div class="row g-4">
            <!-- Présentation du réseau -->
            <div class="col-md-5">
                <img src="<?php echo url('/'); ?>/images/logo2.png" alt="Brit Hotel" width="64" class="rounded-3 mb-3">
                <p class="mb-0">Souriez, c'est un Brit Hotel : des hôtels confortables au cœur des villes,
                    avec Wi-Fi et petit-déjeuner, à réserver directement en ligne.</p>
            </div>
            <!-- Liens vers les pages du site -->
            <div class="col-6 col-md-3">
                <h6>Le site</h6>
                <ul class="list-unstyled mb-0">
                    <li class="mb-2"><a href="<?php echo url('/'); ?>/hotels">Nos hôtels</a></li>
                    <li class="mb-2"><a href="<?php echo url('/'); ?>/rechercher">Rechercher un hôtel</a></li>
                    <li><a href="<?php echo url('/'); ?>/reservation">Réserver</a></li>
                </ul>
            </div>
            <!-- Liens du compte client -->
            <div class="col-6 col-md-4">
                <h6>Mon compte</h6>
                <ul class="list-unstyled mb-0">
                    <li class="mb-2"><a href="<?php echo url('/'); ?>/client">Créer un compte</a></li>
                    <li class="mb-2"><a href="<?php echo url('/'); ?>/connexion">Se connecter</a></li>
                    <li><a href="<?php echo url('/'); ?>/reservations">Mes réservations</a></li>
                </ul>
            </div>
        </div>
    </div>
    <div class="bh-pied-bas">
        <div class="container py-3 d-flex flex-wrap justify-content-between gap-2">
            <span>&copy; 2026 Brit Hotel</span>
            <span>Projet BTS SIO SLAM – Mouad TOUNANI et Dorian LORON MORRA</span>
        </div>
    </div>
</footer>
<!-- Remplacement des balises <i data-feather="..."> par les icônes Feather -->
<script>feather.replace();</script>
