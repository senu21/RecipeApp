import SwiftUI
import MapKit

// Model for a store
struct Store: Identifiable {
    let id = UUID()
    let name: String
    let coordinate: CLLocationCoordinate2D
}

// UIViewRepresentable wrapper for MKMapView
struct MapView: UIViewRepresentable {
    @Binding var region: MKCoordinateRegion
    var stores: [Store]

    func makeUIView(context: Context) -> MKMapView {
        let mapView = MKMapView()
        mapView.showsUserLocation = true
        mapView.delegate = context.coordinator
        return mapView
    }

    func updateUIView(_ uiView: MKMapView, context: Context) {
        uiView.setRegion(region, animated: true)

        // Remove old annotations before adding new ones
        uiView.removeAnnotations(uiView.annotations)

        // Add pins for stores
        let annotations = stores.map { store -> MKPointAnnotation in
            let annotation = MKPointAnnotation()
            annotation.coordinate = store.coordinate
            annotation.title = store.name
            return annotation
        }
        uiView.addAnnotations(annotations)
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, MKMapViewDelegate {
        var parent: MapView

        init(_ parent: MapView) {
            self.parent = parent
        }

        // Customize pins here if needed (optional)
    }
}
