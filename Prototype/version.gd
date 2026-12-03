extends SceneTree

# Numéro de version unique du jeu.
#
# La référence est config/version dans project.godot : le menu et la fenêtre
# À propos la lisent directement. Ce script recopie ce numéro dans les autres
# fichiers qui l'écrivent en toutes lettres, ou vérifie qu'ils sont à jour.
#
#   godot --headless --path Prototype --script res://version.gd -- 1.2.0
#       passe le projet en 1.2.0 partout où c'est automatique.
#   godot --headless --path Prototype --script res://version.gd -- --check
#       vérifie que tous les fichiers donnent la version de project.godot
#       (y compris les sections « Nouveautés », à réécrire à la main).
#   godot --headless --path Prototype --script res://version.gd -- --check v1.2.0
#       vérifie en plus que le tag correspond.

const SEMVER := "^\\d+\\.\\d+\\.\\d+$"

# file : chemin depuis la racine du dépôt. pattern : le groupe 1 contient la version.
# auto : mis à jour par le script ; sinon seulement vérifié (texte à réécrire).
# suffix : ajouté à la version (Windows attend quatre nombres).
# first : seule la première occurrence compte (la version la plus récente du journal).
const PLACES := [
	{"file": "Prototype/project.godot", "pattern": "^config/version=\"([^\"]*)\"", "auto": true},
	{"file": "Prototype/export_presets.cfg", "pattern": "^application/file_version=\"([^\"]*)\"", "auto": true, "suffix": ".0"},
	{"file": "Prototype/export_presets.cfg", "pattern": "^application/product_version=\"([^\"]*)\"", "auto": true, "suffix": ".0"},
	{"file": "Prototype/README.md", "pattern": "^Version Windows (\\S+),", "auto": true},
	{"file": "distribution/LISEZ-MOI.txt", "pattern": "· version (\\S+) · Windows x64", "auto": true},
	{"file": "distribution/LISEZ-MOI.txt", "pattern": "^NOUVEAUTÉS DE LA VERSION (\\S+)", "auto": false},
	{"file": "docs/index.html", "pattern": "<small>Version (\\S+) · Windows x64", "auto": true},
	{"file": "docs/index.html", "pattern": "<p>Fluvial Strike (\\S+) · Windows x64", "auto": true},
	{"file": "docs/index.html", "pattern": "Nouveautés de la (\\S+)</h3>", "auto": false},
	{"file": "CHANGELOG.md", "pattern": "^## (\\d+\\.\\d+\\.\\d+)", "auto": false, "first": true},
]

var _root := ""


func _initialize() -> void:
	_root = ProjectSettings.globalize_path("res://").path_join("..").simplify_path()
	var args := OS.get_cmdline_user_args()
	if args.size() >= 1 and args[0] == "--check":
		quit(_check(args[1] if args.size() > 1 else ""))
	elif args.size() == 1 and _is_version(args[0]):
		quit(_bump(args[0]))
	else:
		printerr("Usage : -- X.Y.Z pour changer de version, -- --check [vX.Y.Z] pour vérifier.")
		quit(2)


func _is_version(text: String) -> bool:
	var semver := RegEx.create_from_string(SEMVER)
	return semver.search(text) != null


func _current() -> String:
	var text := FileAccess.get_file_as_string(_root.path_join("Prototype/project.godot"))
	var found := RegEx.create_from_string("(?m)^config/version=\"([^\"]*)\"").search(text)
	return found.get_string(1) if found else ""


func _matches(place: Dictionary) -> Array[RegExMatch]:
	var text := FileAccess.get_file_as_string(_root.path_join(place.file))
	return RegEx.create_from_string("(?m)" + place.pattern).search_all(text)


func _check(tag: String) -> int:
	var version := _current()
	var errors := 0
	if not _is_version(version):
		printerr("project.godot : config/version=\"%s\" n'est pas de la forme X.Y.Z" % version)
		return 1
	if tag != "" and tag != "v" + version:
		printerr("Le tag %s ne correspond pas à la version %s de project.godot" % [tag, version])
		errors += 1
	for place in PLACES:
		var expected: String = version + place.get("suffix", "")
		var found := _matches(place)
		if place.get("first", false) and found.size() > 1:
			found = found.slice(0, 1)
		if found.is_empty():
			printerr("%s : motif introuvable (%s)" % [place.file, place.pattern])
			errors += 1
		for item in found:
			if item.get_string(1) != expected:
				printerr("%s : « %s » au lieu de %s%s" % [place.file, item.get_string(0).strip_edges(), expected,
					"" if place.auto else " (section à réécrire à la main)"])
				errors += 1
	print("Version %s : %s" % [version, "cohérente partout" if errors == 0 else "%d écart(s)" % errors])
	return int(errors > 0)


func _bump(version: String) -> int:
	var texts := {}
	for place in PLACES:
		if not place.auto:
			continue
		if not texts.has(place.file):
			texts[place.file] = FileAccess.get_file_as_string(_root.path_join(place.file))
		var text: String = texts[place.file]
		var found := RegEx.create_from_string("(?m)" + place.pattern).search_all(text)
		if found.is_empty():
			printerr("%s : motif introuvable (%s), rien n'a été modifié" % [place.file, place.pattern])
			return 1
		found.reverse()
		for item in found:
			text = text.substr(0, item.get_start(1)) + version + place.get("suffix", "") + text.substr(item.get_end(1))
		texts[place.file] = text
	for file in texts:
		var out := FileAccess.open(_root.path_join(file), FileAccess.WRITE)
		out.store_string(texts[file])
		out.close()
		print("Mis à jour : ", file)
	print("Version %s. Réécris maintenant les nouveautés :" % version)
	for place in PLACES:
		if not place.auto:
			print("  - ", place.file, " (", place.pattern, ")")
	return 0
