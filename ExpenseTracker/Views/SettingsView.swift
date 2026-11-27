//
//  SettingsView.swift
//  ExpenseTracker
//
//  Created by MacBook Pro on 18/11/2026.
//


import SwiftUI

struct SettingsView: View {
    @State private var selectedCurrency = ""
    @State private var notificationsEnabled = false

    var body: some View {


        NavigationStack {

            VStack(spacing: 20){
                NavigationLink(destination: MyProfileView()) {
                    
                    
                    HStack(spacing: 20) {
                        
                        Image(systemName: "person.crop.circle.fill")
                            .font(.system(size: 45))
                            .foregroundStyle(.white)
                        
                        VStack(alignment: .leading, spacing: 6) {
                            
                            Text("My Profile")
                                .font(.headline)
                                .bold()
                                .foregroundStyle(Color.white)
                            
                            Text("View and edit your profile")
                                .font(.subheadline)
                                .foregroundStyle(Color.white)
                        }
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .foregroundStyle(.white)
                            .font(.headline)
                    }
                    
                    .padding()
                    .frame(maxWidth: .infinity , minHeight: 100)
                    .background(Color.blue.opacity(0.90))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                }
                .buttonStyle(.plain)

                VStack {

                    Text("Currency")
                        .font(.title3)
                        .bold()
                        .foregroundStyle(.black)

                    Picker("Select Currency", selection: $selectedCurrency) {

                        Text("PKR").tag("PKR")

                        Text("USD").tag("USD")

                        Text("EUR").tag("EUR")
                    }
                    .bold()
                    .pickerStyle(.segmented)
                    .padding()
//                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(Color.black)
                    .background(Color.gray.opacity(0.20))
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                }
                
                VStack(alignment: .leading, spacing: 15) {

                    HStack(spacing: 15) {

                        Image(systemName: "bell.fill")
                            .font(.system(size: 25))
                            .foregroundStyle(.blue)

                        VStack(alignment: .leading, spacing: 5) {

                            Text("Notifications")
                                .font(.headline)
                                .foregroundStyle(.black)

                            Text("Manage your app notifications")
                                .font(.caption)
                                .foregroundStyle(.gray)
                        }

                        Spacer()
                    }

                    Toggle("Enable Notifications", isOn: $notificationsEnabled)
                        .foregroundStyle(.black)
                }
                .padding()
                .background(Color.gray.opacity(0.2))
                .clipShape(RoundedRectangle(cornerRadius: 15))
                
                
            }
            .padding()
            Spacer()
            .frame(maxWidth: .infinity , maxHeight: .infinity)
            .appBackground()

            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Settings")
                        .foregroundStyle(.black)
                        .font(.title)
                        .bold()
                }
            }
        }
    }
}

#Preview {
    SettingsView()
}
