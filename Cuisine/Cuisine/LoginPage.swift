//
//  LoginPage.swift
//  Cuisine
//
//  Created by posin piyapitakwong on 29/4/2568 BE.
//

import SwiftUI
import FirebaseAuth

class AppViewModel: ObservableObject{
    
    let auth = Auth.auth()
    
    @Published var login = false
    
    var isSignIn: Bool {
        return auth.currentUser != nil
    }
    
    func signIn(email: String, password: String){
        auth.signIn(withEmail: email,
                    password: password) { [weak self] result, error in
            guard result != nil, error == nil else {
                return 
            }
            
            DispatchQueue.main.async {
                //success
                self?.login = true
                
            }
        }
            
    }
    
    func signUp(email: String, password: String) {
        auth.createUser(withEmail: email, password: password) { [weak self] result, error in
            guard result != nil, error == nil else {
                return
            }
            
            DispatchQueue.main.async {
                //success
                self?.login = true
                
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
        NavigationView{
            if viewModel.login {
                VStack{
                    
                    HomePage()
                
                    Button(action: {
                        viewModel.signOut()
                    }, label: {
                        Text("Sign Out")
                            .frame(width: 120, height: 50)
                            .foregroundStyle(.white)
                            .background(.blue)
                            .padding()
                    })
                    .clipShape(RoundedRectangle(cornerRadius: 20.0))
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
    @State var email = ""
    @State var password = ""
    @State private var isLoading = false
    
    @EnvironmentObject var viewModel: AppViewModel
    
    var body: some View {
 
            VStack {
                Text("Welcome to Cuisine")
                
                VStack{
                    TextField("Email Address:", text: $email)
                        .autocorrectionDisabled(true)
                        .textInputAutocapitalization(.none)
                        .padding()
                    SecureField("Password:", text: $password)
                        .autocorrectionDisabled(true)
                        .textInputAutocapitalization(.none)
                        .padding()
                    
                    if isLoading {
                        ProgressView()
                            .padding()
                    } else {
                        Button(action: {
                            guard !email.isEmpty, !password.isEmpty else {
                                return
                            }
                            
                            viewModel.signIn(email: email, password: password)
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                                            isLoading = false
                            }
                        },
                               label: {
                            Text("Sign in")
                                .frame(width: 100, height: 50)
                                .clipShape(RoundedRectangle(cornerRadius: 300))
                                .foregroundStyle(.white)
                                .background(.blue)
                        })
                        .clipShape(RoundedRectangle(cornerRadius: 20.0))
                        
                    }
                    
                    NavigationLink("Don't have an account? Sign Up!", destination: SignUpView())
                        .padding()
                }
                
                .padding()
                
                Spacer()
            }
            .navigationTitle("Sign In")
    }
}

struct SignUpView: View {
    @State var email = ""
    @State var password = ""
    @State private var isLoading = false
    
    @EnvironmentObject var viewModel: AppViewModel
    
    var body: some View {
 
            VStack {
                
                VStack{
                    TextField("Email Address:", text: $email)
                        .autocorrectionDisabled(true)
                        .textInputAutocapitalization(.none)
                        .padding()
                    SecureField("Password:", text: $password)
                        .autocorrectionDisabled(true)
                        .textInputAutocapitalization(.none)
                        .padding()
                    
                    if isLoading {
                        ProgressView()
                            .padding()
                    } else {
                        Button(action: {
                            guard !email.isEmpty, !password.isEmpty else {
                                return
                            }
                            
                            viewModel.signUp(email: email, password: password)
                        },
                               label: {
                            Text("Create Account")
                                .frame(width: 200, height: 50)
                                .clipShape(RoundedRectangle(cornerRadius: 300))
                                .foregroundStyle(.white)
                                .background(.blue)
                        })
                        .clipShape(RoundedRectangle(cornerRadius: 20.0))
                    }
                }
                .padding()
                Spacer()
            }
            .navigationTitle("Sign Up")
    }
}



//#Preview {
    //LoginPage()
       
//}
