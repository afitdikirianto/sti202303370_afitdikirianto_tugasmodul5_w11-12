class EventModel {
  final String title;
  final double lat;
  final double lng;

  EventModel({required this.title, required this.lat, required this.lng});
}

List<EventModel> eventList = [
  EventModel(title: 'Seminar AI', lat: -7.4246, lng: 109.2332),
  EventModel(title: 'Job Fair Kampus', lat: -7.4261, lng: 109.2315),
  EventModel(title: 'Expo UKM', lat: -7.4229, lng: 109.2350),
];
