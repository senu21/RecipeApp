import SwiftUI
import LocalAuthentication

struct LoginSignupView: View {
    @AppStorage("status") private var logged = false
    @AppStorage("savedEmail") private var savedEmail = ""
    @AppStorage("savedPassword") private var savedPassword = ""
    
    @State private var email = ""
    @State private var password = ""
    @State private var isSignup = false
    @State private var alertMsg = ""
    @State private var showAlert = false
    
    var body: some View {
        VStack(spacing: 20) {
            Text(isSignup ? "Sign Up" : "Login")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            TextField("Email", text: $email)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .autocapitalization(.none)
            
            SecureField("Password", text: $password)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            Button(isSignup ? "Sign Up" : "Login") {
                if isSignup {
                    signup()
                } else {
                    login()
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            
            // Face ID / Touch ID Login
            if !isSignup {
                Button(action: authenticateWithBiometrics) {
                    Label("Login with Face ID", systemImage: "faceid")
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }
            
            Button(isSignup ? "Already have an account? Login" :
                   "Don’t have an account? Sign Up") {
                isSignup.toggle()
            }
            .padding(.top, 10)
            .foregroundColor(.blue)
        }
        .padding()
        .alert(isPresented: $showAlert) {
            Alert(title: Text("Message"),
                  message: Text(alertMsg),
                  dismissButton: .default(Text("OK")))
        }
    }
    
    // MARK: - Signup
    private func signup() {
        if !savedEmail.isEmpty && savedEmail == email {
            alertMsg = "User already exists!"
            showAlert = true
            return
        }
        savedEmail = email
        savedPassword = password
        alertMsg = "Signup successful! Please login."
        showAlert = true
        isSignup = false
    }
    
    // MARK: - Login
    private func login() {
        if email == savedEmail && password == savedPassword {
            logged = true
        } else {
            alertMsg = "Invalid email or password."
            showAlert = true
        }
    }
    
    // MARK: - Face ID / Touch ID
    private func authenticateWithBiometrics() {
        let context = LAContext()
        var error: NSError?
        
        // Check if biometrics available
        if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
            let reason = "Login securely with Face ID / Touch ID"
            
            context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) { success, authError in
                DispatchQueue.main.async {
                    if success {
                        logged = true
                    } else {
                        alertMsg = "Authentication failed"
                        showAlert = true
                    }
                }
            }
        } else {
            alertMsg = "Biometric authentication not available"
            showAlert = true
        }
    }
}
