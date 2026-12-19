<!-- Menu commun à toutes les pages (fixé en haut de l'écran) ; replié en bouton « hamburger » sous 1200 px -->
<nav class="navbar navbar-expand-xl navbar-light bg-white shadow-sm sticky-top bh-nav">
    <div class="container">
        <a class="navbar-brand" href="<?php echo url('/'); ?>/">
            <img src="<?php echo url('/'); ?>/images/logo.png" alt="Brit Hotel" height="40">
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#menu">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="menu">
            <ul class="navbar-nav me-auto ms-xl-4">
                <!-- Le lien de la page affichée est mis en évidence (classe active) -->
                <li class="nav-item"><a class="nav-link <?php if (request()->is('hotels')) { echo 'active'; } ?>" href="<?php echo url('/'); ?>/hotels"><i data-feather="map-pin"></i> Nos hôtels</a></li>
                <li class="nav-item"><a class="nav-link <?php if (request()->is('rechercher')) { echo 'active'; } ?>" href="<?php echo url('/'); ?>/rechercher"><i data-feather="search"></i> Rechercher un hôtel</a></li>
                <?php
                // Menu adapté : le client est-il connecté ? (variable session 'client')
                if (session('client'))
                {
                ?>
                    <li class="nav-item"><a class="nav-link <?php if (request()->is('reservation')) { echo 'active'; } ?>" href="<?php echo url('/'); ?>/reservation"><i data-feather="calendar"></i> Réserver</a></li>
                    <li class="nav-item"><a class="nav-link <?php if (request()->is('reservations')) { echo 'active'; } ?>" href="<?php echo url('/'); ?>/reservations"><i data-feather="list"></i> Mes réservations</a></li>
                <?php
                }
                ?>
            </ul>
            <?php
            // Client connecté : son nom et le bouton de déconnexion ; sinon : créer un compte et se connecter
            if (session('client'))
            {
            ?>
                <span class="navbar-text me-3"><i data-feather="user"></i> Bonjour <strong><?php echo e(session('client')->nom); ?></strong></span>
                <a class="btn btn-outline-secondary btn-sm px-3" href="<?php echo url('/'); ?>/deconnexion"><i data-feather="log-out"></i> Se déconnecter</a>
            <?php
            }
            else
            {
            ?>
                <a class="nav-link me-2 <?php if (request()->is('client')) { echo 'active'; } ?>" href="<?php echo url('/'); ?>/client">Créer un compte</a>
                <a class="btn btn-primary btn-sm px-3" href="<?php echo url('/'); ?>/connexion"><i data-feather="log-in"></i> Se connecter</a>
            <?php
            }
            ?>
        </div>
    </div>
</nav>
