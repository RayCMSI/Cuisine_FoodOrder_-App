//
//  LoginPage.swift
//  Cuisine
//
//  Created by posin piyapitakwong on 29/4/2568 BE.
//

import SwiftUI
import FirebaseAuth


class AppViewModel: ObservableObject {
    let auth = Auth.auth()
    
    @Published var login = false
    @Published var errorMessage: String?

    
    var isSignIn: Bool {
        auth.currentUser != nil
    }
    
    func signIn(email: String, password: String) {
        auth.signIn(withEmail: email, password: password) { [weak self] result, error in
           
            DispatchQueue.main.async {
                if let error = error as NSError? {
                    switch error.code {
                        case AuthErrorCode.wrongPassword.rawValue,
                             AuthErrorCode.invalidEmail.rawValue,
                             AuthErrorCode.userNotFound.rawValue:
                            self?.errorMessage = "Incorrect email or password."
                        default:
                            self?.errorMessage = error.localizedDescription
                        }
                        self?.login = false
                    } else {
                        self?.errorMessage = nil
                        self?.login = true
                }
            }
        }
    }
    
    func signUp(email: String, password: String, name: String) {
        auth.createUser(withEmail: email, password: password) { [weak self] result, error in
           guard let user = result?.user, error == nil else {
               return
            }
            
            let changeRequest = user.createProfileChangeRequest()
            changeRequest.displayName = name
            changeRequest.commitChanges { error in
                guard error == nil else {
                    return
                }
                DispatchQueue.main.async {
                    self?.login = true
                }
            }
        }
    }
    
    func signOut() {
        try? auth.signOut()
        self.login = false
    }
}


struct LoginPage: View {
    @EnvironmentObject var viewModel: AppViewModel
    
    var body: some View {
        NavigationView {
            if viewModel.login {
                VStack {
                    MainTabView()
                    
                }
            } else {
                SignInView()
                
            }
            
        }
        .onAppear {
            viewModel.login = viewModel.isSignIn
        }
        
           
    }
}


struct SignInView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var isLoading = false
    
    @EnvironmentObject var viewModel: AppViewModel
    
    var body: some View {
        VStack {
            Text("Welcome to Cuisine")
                .font(.largeTitle)
                .transaction{ transaction in
                    transaction.animation = nil
                }
                .padding(.bottom, 40)
            
            VStack(spacing: 16) {
                TextField("Email Address", text: $email)
                    .autocorrectionDisabled(true)
                    .textInputAutocapitalization(.none)
                    .transaction{ transaction in
                        transaction.animation = nil
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(8)
                
                SecureField("Password", text: $password)
                    .autocorrectionDisabled(true)
                    .textInputAutocapitalization(.none)
                    .transaction{ transaction in
                        transaction.animation = nil
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(8)
                
                if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .padding(.top, 8)
                }
                
                if isLoading {
                    ProgressView()
                        .padding()
                } else {
                    Button("Sign In") {
                        guard !email.isEmpty, !password.isEmpty else { return }
                        isLoading = true
                        viewModel.signIn(email: email, password: password)
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                            isLoading = false
                        }
                    }
                    .frame(maxWidth: .infinity, minHeight: 50)
                    .foregroundColor(.white)
                    .background(Color.green)
                    .cornerRadius(8)
                    .transaction{ transaction in
                        transaction.animation = nil
                    }
                }
               
                NavigationLink("Don't have an account? Sign Up!", destination: SignUpView())
                    .transaction{ transaction in
                        transaction.animation = nil
                    }
                    .padding(.top, 16)
                RotatingAnimation()
                  
            }
            .padding(.horizontal, 24)
            
            Spacer()
        }
        .navigationTitle("Sign In")
      
    }
}



struct SignUpView: View {
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var isLoading = false
    
    @EnvironmentObject var viewModel: AppViewModel
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Create an Account")
                .font(.largeTitle)
                .padding(.bottom, 40)
            
            VStack(spacing: 16) {
                TextField("Name", text: $name)
                    .autocorrectionDisabled(true)
                    .textInputAutocapitalization(.words)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(8)
                
                TextField("Email Address", text: $email)
                    .autocorrectionDisabled(true)
                    .textInputAutocapitalization(.none)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(8)
                
                SecureField("Password", text: $password)
                    .autocorrectionDisabled(true)
                    .textInputAutocapitalization(.none)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(8)
                
                if isLoading {
                    ProgressView()
                        .padding()
                } else {
                    Button("Create Account") {
                        guard !name.isEmpty, !email.isEmpty, !password.isEmpty else { return }
                        isLoading = true
                        viewModel.signUp(email: email, password: password, name: name)
                    }
                    .frame(width: 200, height: 50)
                    .clipShape(RoundedRectangle(cornerRadius: 300))
                    .foregroundStyle(.white)
                    .background(.blue)
                }
            }
            .padding(.horizontal, 24)
            
            Spacer()
        }
        .navigationTitle("Sign Up")
    }
}


////   Button("Sign Out") {
//viewModel.signOut()
//}
//.frame(width: 120, height: 50)
//.foregroundColor(.white)
//.background(Color.blue)
//.clipShape(RoundedRectangle(cornerRadius: 20))
//.padding()

