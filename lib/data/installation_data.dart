class InstallGuide {
  final String title;
  final String description;
  final List<InstallStep> steps;

  const InstallGuide({
    required this.title,
    required this.description,
    required this.steps,
  });
}

class InstallStep {
  final String title;
  final String description;
  final String code;

  const InstallStep({
    required this.title,
    required this.description,
    this.code = '',
  });
}

class InstallationData {
  static const windows = InstallGuide(
    title: 'Windows',
    description: 'Installer FreeBASIC sur Windows.',
    steps: [
      InstallStep(
        title: 'Télécharger FreeBASIC',
        description:
            'Rendez-vous sur https://www.freebasic.net et téléchargez la version Windows la plus récente (archive .zip ou .7z).',
      ),
      InstallStep(
        title: 'Extraire l\'archive',
        description:
            'Extrayez-la dans un dossier simple, par exemple C:\\FreeBASIC. Ce dossier contient le compilateur fbc.exe (ou fbc64.exe pour la version 64 bits).',
      ),
      InstallStep(
        title: 'Ajouter FreeBASIC au PATH',
        description:
            'Ouvrez « Modifier les variables d\'environnement système », puis Variables d\'environnement > Path > Modifier, et ajoutez le dossier qui contient fbc.exe. Ouvrez ensuite une nouvelle invite de commandes et vérifiez :',
        code: 'fbc -version',
      ),
      InstallStep(
        title: 'Créer un programme',
        description:
            'Dans le Bloc-notes ou VS Code, tapez ce code et enregistrez-le sous le nom hello.bas :',
        code: '10 PRINT "Bonjour le monde !"\n20 END',
      ),
      InstallStep(
        title: 'Compiler et exécuter',
        description:
            'L\'option -lang qb est indispensable pour les exemples de cette application (numéros de ligne, NOM\$, LET, GOSUB). Dans le dossier du fichier, tapez :',
        code: 'fbc -lang qb hello.bas\nhello.exe',
      ),
      InstallStep(
        title: 'En cas de problème',
        description:
            '« fbc n\'est pas reconnu » : le dossier n\'est pas dans le PATH, ou l\'invite de commandes était déjà ouverte.\n'
            'La fenêtre se ferme aussitôt : lancez le programme depuis l\'invite de commandes au lieu de double-cliquer.\n'
            'Erreurs sur les numéros de ligne ou les variables : vérifiez que -lang qb est présent.',
      ),
    ],
  );

  static const linux = InstallGuide(
    title: 'Linux',
    description: 'Installer FreeBASIC sur Linux.',
    steps: [
      InstallStep(
        title: 'Installer les dépendances',
        description: 'Sur Debian ou Ubuntu (les noms varient selon les distributions) :',
        code: 'sudo apt install gcc libncurses-dev libffi-dev libgl1-mesa-dev libx11-dev libxext-dev libxrender-dev libxrandr-dev libxpm-dev',
      ),
      InstallStep(
        title: 'Télécharger FreeBASIC',
        description:
            'Téléchargez l\'archive Linux correspondant à votre système sur https://www.freebasic.net.',
      ),
      InstallStep(
        title: 'Extraire et installer',
        description:
            'Adaptez le nom de l\'archive à celle que vous avez téléchargée. Le script copie FreeBASIC dans /usr/local :',
        code: 'tar -xzf FreeBASIC-*.tar.gz\ncd FreeBASIC-*/\nsudo ./install.sh -i\nfbc -version',
      ),
      InstallStep(
        title: 'Créer un programme',
        description: 'Enregistrez ce code sous le nom hello.bas :',
        code: '10 PRINT "Bonjour le monde !"\n20 END',
      ),
      InstallStep(
        title: 'Compiler et exécuter',
        description:
            'L\'option -lang qb est indispensable pour les exemples de cette application (numéros de ligne, NOM\$, LET, GOSUB) :',
        code: 'fbc -lang qb hello.bas\n./hello',
      ),
      InstallStep(
        title: 'En cas de problème',
        description:
            '« fbc : commande introuvable » : vérifiez que /usr/local/bin est dans le PATH.\n'
            '« cannot find -l... » : il manque une bibliothèque de la première étape.\n'
            'Erreurs sur les numéros de ligne ou les variables : vérifiez que -lang qb est présent.',
      ),
    ],
  );

  static const macos = InstallGuide(
    title: 'macOS',
    description: 'Utiliser QB64 sur macOS.',
    steps: [
      InstallStep(
        title: 'Choisir QB64',
        description:
            'FreeBASIC ne propose pas de version macOS officielle à jour. Utilisez plutôt QB64, un éditeur et compilateur compatible avec QBasic.',
      ),
      InstallStep(
        title: 'Installer les outils Apple',
        description: 'QB64 a besoin du compilateur fourni par Apple. Dans le Terminal :',
        code: 'xcode-select --install',
      ),
      InstallStep(
        title: 'Installer QB64',
        description:
            'Téléchargez la version macOS depuis le site du projet, extrayez-la, puis lancez le script d\'installation présent dans le dossier.',
      ),
      InstallStep(
        title: 'Écrire et exécuter',
        description: 'Dans l\'éditeur de QB64, tapez ce code puis appuyez sur F5 :',
        code: '10 PRINT "Bonjour le monde !"\n20 END',
      ),
    ],
  );
}
