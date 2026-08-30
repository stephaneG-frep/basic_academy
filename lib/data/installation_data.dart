class InstallGuide {
  final String title;
  final String description;
  final List<InstallStep> steps;

  InstallGuide({
    required this.title,
    required this.description,
    required this.steps,
  });
}

class InstallStep {
  final String title;
  final String description;
  final String code;

  InstallStep({
    required this.title,
    required this.description,
    this.code = '',
  });
}

class InstallationGuides {
  final InstallGuide windows;
  final InstallGuide linux;
  final InstallGuide macos;

  InstallationGuides({
    required this.windows,
    required this.linux,
    required this.macos,
  });
}

class InstallationData {
  static InstallationGuides get guides {
    final data = getInstallationGuides();
    return InstallationGuides(
      windows: _parseGuide('Windows', data['Windows']!),
      linux: _parseGuide('Linux', data['Linux']!),
      macos: _parseGuide('macOS', data['macOS']!),
    );
  }

  static InstallGuide _parseGuide(String title, List<Map<String, String>> steps) {
    return InstallGuide(
      title: title,
      description: steps.first['content']!.split('\n').first,
      steps: steps.map((s) => InstallStep(
        title: s['title']!,
        description: s['content']!,
        code: s['content']!.contains('\n') ? s['content']!.split('\n').skip(1).join('\n') : '',
      )).toList(),
    );
  }
}

Map<String, List<Map<String, String>>> getInstallationGuides() {
  return {
    'Windows': [
      {
        'title': 'Télécharger FreeBASIC',
        'content':
            'Rendez-vous sur le site officiel de FreeBASIC : https://www.freebasic.net. '
            'Cliquez sur "Downloads" puis téléchargez la version la plus récente pour Windows (fichier .exe ou .zip). '
            'Choisissez la version 32 bits ou 64 bits selon votre système d\'exploitation. '
            'Le fichier s\'appelle généralement fbc-xxx-win.exe ou fbc-xxx-win64.zip.',
      },
      {
        'title': 'Installer FreeBASIC',
        'content':
            'Si vous avez téléchargé le fichier .exe, double-cliquez dessus et suivez l\'assistant d\'installation. '
            'Choisissez le répertoire d\'installation (par défaut C:\\FreeBASIC). '
            'Si vous avez téléchargé un .zip, extrayez-le dans le répertoire de votre choix, par exemple C:\\FreeBASIC. '
            'Ajoutez le répertoire bin de FreeBASIC aux variables d\'environnement PATH pour pouvoir l\'utiliser depuis n\'importe quel dossier.',
      },
      {
        'title': 'Configurer l\'environnement',
        'content':
            'Ouvrez l\'Explorateur de fichiers, faites un clic droit sur "Ce PC" puis "Propriétés". '
            'Cliquez sur "Paramètres système avancés" puis "Variables d\'environnement". '
            'Dans "Variables système", sélectionnez "Path" et cliquez "Modifier". '
            'Ajoutez le chemin vers le dossier bin de FreeBASIC (par exemple C:\\FreeBASIC\\bin). '
            'Cliquez sur OK pour valider.',
      },
      {
        'title': 'Créer un fichier BASIC',
        'content':
            'Ouvrez un éditeur de texte (Bloc-notes, Notepad++, VS Code). '
            'Tapez votre code BASIC, par exemple :\n'
            'PRINT "Bonjour le monde !"\n'
            'END\n'
            'Enregistrez le fichier avec l\'extension .bas, par exemple hello.bas. '
            'Placez le fichier dans un répertoire dédié à vos projets, par exemple C:\\MesProjets\\BASIC\\.',
      },
      {
        'title': 'Compiler le programme',
        'content':
            'Ouvrez l\'invite de commandes (cmd) ou PowerShell. '
            'Naviguez vers le répertoire contenant votre fichier :\ncd C:\\MesProjets\\BASIC\n'
            'Compilez avec la commande :\nfbc -o hello.exe hello.bas\n'
            'Le fichier hello.exe est maintenant créé dans le même répertoire.',
      },
      {
        'title': 'Exécuter le programme',
        'content':
            'Dans l\'invite de commandes, tapez :\nhello.exe\n'
            'Vous verrez s\'afficher "Bonjour le monde !". '
            'Vous pouvez aussi double-cliquer sur hello.exe dans l\'Explorateur de fichiers. '
            'Si le programme a une fenêtre graphique, elle s\'ouvrira automatiquement.',
      },
      {
        'title': 'Résoudre les problèmes courants',
        'content':
            'Si "fbc" n\'est pas reconnu : vérifiez que le chemin est bien ajouté aux variables d\'environnement PATH. '
            'Si l\'erreur "Permission denied" apparaît : exécutez l\'invite de commandes en tant qu\'administrateur. '
            'Si le programme ne s\'affiche pas : vérifiez qu\'il n\'y a pas d\'erreur de compilation dans la sortie. '
            'Pour les programmes graphiques, assurez-vous que le pilote de la carte graphique est à jour.',
      },
    ],
    'Linux': [
      {
        'title': 'Installer FreeBASIC via APT (Debian/Ubuntu)',
        'content':
            'Ouvrez un terminal et tapez :\nsudo apt update\nsudo apt install freebasic\n'
            'FreeBASIC sera installé dans /usr/bin. '
            'Vérifiez l\'installation avec :\nfbc --version',
      },
      {
        'title': 'Installer FreeBASIC depuis le site officiel',
        'content':
            'Si vous n\'utilisez pas Debian/Ubuntu, téléchargez FreeBASIC depuis https://www.freebasic.net/downloads. '
            'Choisissez la version Linux 32 bits ou 64 bits. '
            'Extrayez l\'archive :\ntar -xzf fbc-xxx-linux.tar.gz\n'
            'Entrez dans le dossier extrait :\ncd fbc-xxx-linux\n'
            'Exécutez le script d\'installation :\nsudo ./install.sh',
      },
      {
        'title': 'Configurer l\'environnement',
        'content':
            'Si FreeBASIC n\'est pas dans le PATH, ajoutez-le :\nexport PATH=\$PATH:/usr/local/bin\n'
            'Pour rendre la modification permanente, ajoutez cette ligne à votre fichier ~/.bashrc. '
            'Vérifiez que gcc est installé (nécessaire pour la compilation) :\ngcc --version\n'
            'Si gcc n\'est pas installé :\nsudo apt install build-essential',
      },
      {
        'title': 'Créer et compiler un programme',
        'content':
            'Créez un fichier :\nmkdir -p ~/projets/basic\ncd ~/projets/basic\n'
            'Créez le fichier hello.bas avec votre éditeur préféré :\nnano hello.bas\n'
            'Tapez votre code :\nPRINT "Bonjour le monde !"\nEND\n'
            'Compilez :\nfbc -o hello hello.bas\n'
            'Exécutez :\n./hello',
      },
      {
        'title': 'Compiler avec les options avancées',
        'content':
            'Pour compiler en mode 64 bits :\nfbc -arch 64 -o hello hello.bas\n'
            'Pour optimiser le code :\nfbc -O2 -o hello hello.bas\n'
            'Pour compiler avec le support graphique :\nfbc -s gui -o hello hello.bas\n'
            'Pour créer une librairie :\nfbc -lib monlib.bas -o libmonlib.a',
      },
      {
        'title': 'Résoudre les problèmes courants',
        'content':
            'Si l\'erreur "command not found" : vérifiez que FreeBASIC est dans le PATH. '
            'Si l\'erreur "cannot find -lGL" : installez les bibliothèques graphiques :\nsudo apt install libgl1-mesa-dev\n'
            'Si le programme ne démarre pas : vérifiez les permissions avec ls -l hello. '
            'Pour les permissions :\nchmod +x hello',
      },
    ],
    'macOS': [
      {
        'title': 'Installer via Homebrew (recommandé)',
        'content':
            'Si Homebrew n\'est pas installé, installez-le d\'abord :\n'
            '/bin/bash -c "\$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"\n'
            'Installez ensuite FreeBASIC :\nbrew install freebasic\n'
            'Vérifiez l\'installation :\nfbc --version',
      },
      {
        'title': 'Installer depuis le site officiel',
        'content':
            'Rendez-vous sur https://www.freebasic.net/downloads. '
            'Téléchargez la version macOS correspondant à votre architecture (Intel ou Apple Silicon). '
            'Extrayez l\'archive :\ntar -xzf fbc-xxx-macosx.tar.gz\n'
            'Déplacez FreeBASIC dans un répertoire permanent :\nsudo mv fbc /usr/local/bin/\n'
            'Ajoutez-le au PATH si nécessaire :\nexport PATH=\$PATH:/usr/local/bin/fbc/bin',
      },
      {
        'title': 'Configurer Xcode Command Line Tools',
        'content':
            'FreeBASIC nécessite les outils de développement Apple. Installez-les :\nxcode-select --install\n'
            'Cela installera le compilateur clang et les outils nécessaires. '
            'Vérifiez l\'installation :\nclang --version\n'
            'Si vous avez déjà Xcode, ouvrez-le une première fois pour accepter la licence.',
      },
      {
        'title': 'Créer et compiler un programme',
        'content':
            'Créez un répertoire pour votre projet :\nmkdir -p ~/projets/basic\ncd ~/projets/basic\n'
            'Créez le fichier hello.bas :\ntouch hello.bas\nnano hello.bas\n'
            'Tapez :\nPRINT "Bonjour le monde !"\nEND\n'
            'Compilez :\nfbc -o hello hello.bas\n'
            'Exécutez :\n./hello',
      },
      {
        'title': 'Compiler pour macOS',
        'content':
            'Pour compiler avec le support graphique natif :\nfbc -s gui -o hello hello.bas\n'
            'Pour compiler en mode 64 bits :\nfbc -arch 64 -o hello hello.bas\n'
            'Pour optimiser :\nfbc -O2 -o hello hello.bas\n'
            'Pour créer une application .app, vous pouvez encapsuler l\'exécutable dans un bundle macOS.',
      },
      {
        'title': 'Résoudre les problèmes courants',
        'content':
            'Si l\'erreur "xcrun: error" : installez ou réinstallez Xcode Command Line Tools. '
            'Si FreeBASIC ne trouve pas les bibliothèques : installez les dépendances avec brew. '
            'Pour les permissions d\'exécution :\nchmod +x hello\n'
            'Si le programme est bloqué par Gatekeeper :\nxattr -d com.apple.quarantine hello\n'
            'Vérifiez la signature :\ncodesign --verify hello',
      },
    ],
  };
}
