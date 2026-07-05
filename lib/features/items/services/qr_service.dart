class QrService {
  String generateItemTag(String itemId) {
    return 'findback-item-$itemId';
  }

  String? parseItemIdFromTag(String tag) {
    if (tag.startsWith('findback-item-')) {
      return tag.replaceFirst('findback-item-', '');
    }
    return null;
  }
}
