//
//  AuthenticationSessionContextProvider.swift
//  IFTTTConnectSDK
//
//  Copyright © 2021 IFTTT. All rights reserved.
//

import AuthenticationServices

/// A class that conforms to `ASWebAuthenticationPresentationContextProviding`.
@available(iOS 12.0, *)
class AuthenticationSessionContextPresentationProvider: NSObject, ASWebAuthenticationPresentationContextProviding {
    /// The window context that the presentation of the authentication should take place in.
    let presentationContext: UIWindow
    
    /// Creates an instance of `AuthenticationSessionContextProvider`.
    ///
    /// - Parameters:
    ///     - presentationContext: The `UIWindow` instance to use in conforming to `ASWebAuthenticationPresentationContextProviding`.
    init(presentationContext: UIWindow) {
        self.presentationContext = presentationContext
        super.init()
    }
    
    func presentationAnchor(for session: ASWebAuthenticationSession) -> ASPresentationAnchor {
        return presentationContext
    }
}

@available(iOS 13.0, *)
extension AuthenticationSessionContextPresentationProvider: ASAuthorizationControllerPresentationContextProviding {
    func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
        return presentationContext
    }
}
