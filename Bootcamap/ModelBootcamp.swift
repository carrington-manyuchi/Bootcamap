//
//  ModelBootcamp.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/10/14.
//

import SwiftUI

struct UserModel: Identifiable {
    let id: String = UUID().uuidString
    let displayName: String
    let userName: String
    let followerCount: Int
    let isVerified: Bool
}

struct ModelBootcamp: View {
    @State var users: [UserModel] = [
        UserModel(displayName: "Nick", userName: "nick123", followerCount: 100, isVerified: true),
        UserModel(displayName: "Emily", userName: "emily95", followerCount: 55, isVerified: false),
        UserModel(displayName: "David", userName: "david100", followerCount: 200, isVerified: false),
        UserModel(displayName: "John", userName: "johnDoe", followerCount: 120, isVerified: true),
        UserModel(displayName: "Mary", userName: "maryJane", followerCount: 80, isVerified: false),
        UserModel(displayName: "Alex", userName: "alexander", followerCount: 150, isVerified: true),
        UserModel(displayName: "Sophia", userName: "sophia12", followerCount: 30, isVerified: true),
    ]
    
    var body: some View {
        
        NavigationStack {
            List {
                ForEach(users) { user in
                    HStack {
                        Circle()
                            .frame(width: 35, height: 35)
                        VStack(alignment: .leading) {
                            Text(user.displayName)
                            Text("@\(user.userName)")
                                .font(.caption)
                                .foregroundStyle(.gray)
                        }
                        Spacer()
                        
                         if user.isVerified {
                             Image(systemName: "checkmark.seal.fill")
                                 .foregroundStyle(.blue)
                        }
                       
                        VStack {
                            Text("\(user.followerCount)")
                            Text("Followers")
                                .font(.caption)
                                .foregroundStyle(.gray)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    ModelBootcamp()
}
