import Foundation
import CryptoSwift

@objc public final class A1AESGCM: NSObject {
    @objc(seal:key:iv:aad:)
    public static func seal(_ plaintext: Data, key: Data, iv: Data, aad: Data) -> [Data]? {
        guard key.count == 32, iv.count == 12 else { return nil }
        let mode = GCM(iv: Array(iv), additionalAuthenticatedData: Array(aad), tagLength: 16, mode: .detached)
        guard let aes = try? AES(key: Array(key), blockMode: mode, padding: .noPadding),
              let ciphertext = try? aes.encrypt(Array(plaintext)),
              let tag = mode.authenticationTag else { return nil }
        return [Data(ciphertext), Data(tag)]
    }

    @objc(open:key:iv:aad:tag:)
    public static func open(_ ciphertext: Data, key: Data, iv: Data, aad: Data, tag: Data) -> Data? {
        guard key.count == 32, iv.count == 12, tag.count == 16 else { return nil }
        let mode = GCM(iv: Array(iv), authenticationTag: Array(tag), additionalAuthenticatedData: Array(aad), mode: .detached)
        guard let aes = try? AES(key: Array(key), blockMode: mode, padding: .noPadding),
              let plaintext = try? aes.decrypt(Array(ciphertext)) else { return nil }
        return Data(plaintext)
    }
}
