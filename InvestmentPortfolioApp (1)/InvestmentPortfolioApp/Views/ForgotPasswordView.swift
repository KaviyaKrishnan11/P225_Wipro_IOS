
import SwiftUI
import SwiftData

struct ForgotPasswordView: View {

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context

    @State private var email = ""
    @State private var newPassword = ""
    @State private var confirmPassword = ""

    @State private var errorMessage = ""
    @State private var successMessage = ""

    private let authenticationService = AuthenticationService()

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(spacing: 20) {

                    Image(systemName: "lock.rotation")
                        .font(.system(size: 55))
                        .foregroundStyle(.blue)
                        .padding(.top, 30)

                    Text("Forgot Password?")
                        .font(.title.bold())

                    Text("Enter your registered email and create a new password.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)

                    VStack(spacing: 15) {

                        TextField("Email Address", text: $email)
                            .keyboardType(.emailAddress)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .textFieldStyle(.roundedBorder)

                        SecureField("New Password", text: $newPassword)
                            .textFieldStyle(.roundedBorder)

                        SecureField("Confirm New Password", text: $confirmPassword)
                            .textFieldStyle(.roundedBorder)
                    }

                    if !errorMessage.isEmpty {
                        Text(errorMessage)
                            .foregroundStyle(.red)
                            .font(.caption)
                            .multilineTextAlignment(.center)
                    }

                    if !successMessage.isEmpty {
                        Text(successMessage)
                            .foregroundStyle(.green)
                            .font(.caption)
                            .multilineTextAlignment(.center)
                    }

                    Button {

                        resetPassword()

                    } label: {

                        Text("Reset Password")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.blue)
                            .foregroundStyle(.white)
                            .clipShape(
                                RoundedRectangle(cornerRadius: 12)
                            )
                    }
                    .disabled(!successMessage.isEmpty)

                    Button("Back to Login") {
                        dismiss()
                    }
                    .padding(.top, 5)

                }
                .padding(25)
            }
            .navigationTitle("Reset Password")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func resetPassword() {

        errorMessage = ""
        successMessage = ""

        do {

            try authenticationService.resetPassword(
                email: email,
                newPassword: newPassword,
                confirmPassword: confirmPassword,
                context: context
            )

            successMessage = "Password reset successfully! You can now log in with your new password."

            email = ""
            newPassword = ""
            confirmPassword = ""

        } catch {

            errorMessage = error.localizedDescription
        }
    }
}

