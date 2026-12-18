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

let libmpvArtifactBase = "https://github.com/media-kit/libmpv-darwin-build/releases/download/v0.7.2/libmpv-xcframeworks_v0.7.2_macos-universal-video-full"
let libmpvChecksums = [
    "Ass": "0ee559f5e0cb2d35c250e62c4d9d057199709ee17870b9abd4cd4929090cb210",
    "Avcodec": "63b32711fe66d521e7a49ffe62017da69b04144a6500189c1c881b16f11ac6e6",
    "Avfilter": "6dbbc45634855862c96d0bfcc1815a002f03024526e4fdfba89583d4cf914de7",
    "Avformat": "cdd440c57bf03b506ebc8c2984cb99f553d70041e8135525c38d130cc159457d",
    "Avutil": "b4752298f42e41d644f3abaef27d5ef251cab8784da97056048f9f1697d12f14",
    "Dav1d": "6aa886a23d17c1312f012641b5b123dd1232f2443f4623906727a963d7daca21",
    "Freetype": "c4cfced16310e1634d50394dabeeec748a5698b4c06cd2133377b5d64e34cfa5",
    "Fribidi": "087811a9d19b202d6a9c25d23db2c58290cd7a679f7cb077cd5f2c53f9473114",
    "Harfbuzz": "8c5dfdb344d2b4d3f86f4d1a9593e85154e93ce23716658631b3f7904f22960b",
    "Mbedcrypto": "f8c85c0625be663a32f6ab0a7ad5b38bab13bdc0ea672f562367604d28f8fda5",
    "Mbedtls": "1329b3d4cec58dce99fdad8d41aad623c358fe1e999a2a7be75cb551a1ac2d7c",
    "Mbedx509": "23fd99acc07f263a72917bd448f48cdfcd5255fd07b21cfdf38114c1ac4eaf1e",
    "Mpv": "86748823569ba702b50f87914e5c612a3f2d87fc1d58cfffd03523e5b0cd2a55",
    "Png16": "60fdf6f2b6c49cf24c23f3e2170e59403ffab373a7cdad0490d0fea679746f5f",
    "Swresample": "f2107170d123d43a9c42c1461eb567f4f8389097d55c78697d4be78377b75899",
    "Swscale": "4d397f8be6f1bc1da9d4bcb854cfdb4a96852025c61b07b34874a864c0386e09",
    "Uchardet": "5c665a0331589ed675cabe80593d337d6313b2c5dbf75d20c925b7440026ab42",
    "Xml2": "11cca0d5726c7401f0d86a03ee0c1df25d7fd661e0d7cadf84ce3804337f3282"
]
let libmpvProductTargets: [String] = ["media_kit_libs_macos_video"] + libmpvTargets

let package = Package(
    name: "media_kit_libs_macos_video",
    platforms: [
        .macOS("10.9")
    ],
    products: [
        .library(name: "media-kit-libs-macos-video", targets: libmpvProductTargets),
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
            name: "media_kit_libs_macos_video",
            dependencies: libmpvTargets.map { framework in .target(name: framework) },
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        )
    ]
)
