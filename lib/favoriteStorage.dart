List<dynamic> globalFavorites = [];
bool isLiked(dynamic item) => globalFavorites.contains(item);
bool toggleLike(dynamic item) {
	if (globalFavorites.contains(item)) {
		globalFavorites.remove(item);
		return false;
	} else {
		globalFavorites.add(item);
		return true;
	}
}
