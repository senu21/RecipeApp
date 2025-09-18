import SwiftUI
import MapKit

struct GroceryMapView: View {
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194), // Default location (San Francisco)
        span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
    )
    
    let stores = [
        Store(name: "Whole Foods Market", coordinate: CLLocationCoordinate2D(latitude: 37.7758, longitude: -122.435)),
        Store(name: "Trader Joe's", coordinate: CLLocationCoordinate2D(latitude: 37.7845, longitude: -122.408)),
        Store(name: "Farmers Market", coordinate: CLLocationCoordinate2D(latitude: 37.765, longitude: -122.42))
    ]
    
    var body: some View {
        NavigationView {
            MapView(region: $region, stores: stores)
                .edgesIgnoringSafeArea(.all)
                .navigationTitle("Nearby Stores")
        }
    }
}
