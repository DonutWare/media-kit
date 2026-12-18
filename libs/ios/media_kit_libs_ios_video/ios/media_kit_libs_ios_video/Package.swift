// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let libmpvTargets = [
    "Ass",
    "Avcodec",
    "Avfilter",
    "Avformat",
    "Avutil",
    "Dav1d",
    "Freetype",
    "Fribidi",
    "Harfbuzz",
    "Mbedcrypto",
    "Mbedtls",
    "Mbedx509",
    "Mpv",
    "Png16",
    "Swresample",
    "Swscale",
    "Uchardet",
    "Xml2"
]

let libmpvArtifactBase = "https://github.com/media-kit/libmpv-darwin-build/releases/download/v0.7.2/libmpv-xcframeworks_v0.7.2_ios-universal-video-full"
let libmpvChecksums = [
    "Ass": "92b947725f4ae79f712e0d1690ec91171f1d15f6554ccbdd16d6b36d7bd2aa01",
    "Avcodec": "71cc9175c1bb82fe80b2b57c0212e2c4b1cdc0a4dd9073e3db55c3ff1d84d8e9",
    "Avfilter": "092815c4d202cf7adaf31116d82385b74ac7e13bbb656aae425e66ef363dbc25",
    "Avformat": "a642087a8bdfc5b26f0f4de14e1d15616a89a44430e3278790c10992b6f986e9",
    "Avutil": "8d5a52f4473b1973f44846252b5f6e45bd2303f96add93b1c72eb38d5058528c",
    "Dav1d": "4e68a83f6e288d58c9e25f2debb93ea58975b4ef738156b28959c3225ebd0941",
    "Freetype": "b03f669d6f75730a97732e090d939943493cc0b12dfa198c70fce60790bd8f6c",
    "Fribidi": "f0acb545a961f87ba3dc7ae6d475feb5ad6b46c8da9f54b679a0879b1d33beb0",
    "Harfbuzz": "f429853fd4de0ad3caadd667a1b6225733fa42f98ea97fa1276aba97d87f39af",
    "Mbedcrypto": "ff5f5a8845d47a4445c63f599ff15e62a88f41af16a4d88f3f5c247b7f9ef0e4",
    "Mbedtls": "8cf9a8aa9ac89c129d7d35596b1d4193b94a17a43f546fea770a2ba2029a83fb",
    "Mbedx509": "73834091317d4e5d61f46a5ad456ac3176ad90c7b0d6706cfb6da6367e2b5077",
    "Mpv": "193e8c9a5cf551d2b7fd745692b3fb12983aa41ef683aa10a6d3d9715a602520",
    "Png16": "b79224998d31c802611e942614641d921931f65940b1daf4b028325a18089d85",
    "Swresample": "3e099fda1a66f2ed0fad1b503f777e1324dbdd77dd6665855e984b00029f7e39",
    "Swscale": "fa5aa4836dbc4c59350a9b78a103608edfb2b556b820bcb7c789448c3643758a",
    "Uchardet": "ea9ed7aa9fd8a6abc8b48949059d8d35a988d429bc3747f35ba51a3a15223aa1",
    "Xml2": "b8a5eb106257a0dfd2167e50f6a78f41ce4a86a18795500c752a655308924739"
]
let libmpvProductTargets: [String] = ["media_kit_libs_ios_video"] + libmpvTargets

let package = Package(
    name: "media_kit_libs_ios_video",
    platforms: [
        .iOS("9.0")
    ],
    products: [
        .library(name: "media-kit-libs-ios-video", targets: libmpvProductTargets),
        .library(name: "Mpv", targets: ["Mpv"])
    ],
    dependencies: [],
    targets: libmpvTargets.map { framework in
        .binaryTarget(
            name: framework,
            url: "\(libmpvArtifactBase)_\(framework).zip",
            checksum: libmpvChecksums[framework]!
        )
    } + [
        .target(
            name: "media_kit_libs_ios_video",
            dependencies: libmpvTargets.map { framework in .target(name: framework) },
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        )
    ]
)
