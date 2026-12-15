Pod::Spec.new do |spec|
	spec.name                = "MapLayr"
	spec.version             = "0.16.1"
	spec.summary             = "High performance mapping for venues."
	spec.homepage            = "https://maplayr.com"
	spec.author              = "AppLayr"
	spec.license             = { :type => "Proprietary", :text => "MapLayr is proprietary software. To publish your app with MapLayr, contact sales@attractions.io for a commercial license." }
	
	spec.platform            = :ios, "15.0"
	
	spec.source              = { :git => "https://github.com/attractions-io/maplayr-ios.git", :tag => "v#{spec.version}" }
	spec.source_files        = "Sources/MapLayr/**/*.swift"
	
	spec.vendored_frameworks = ["MapLayrInternal.xcframework", "MapGeometry.xcframework"]
	spec.preserve_paths      = "download-map"
	
	spec.prepare_command     = <<-CMD
	                                set -e
	                                rm -r MapLayrInternal.xcframework.zip MapLayrInternal.xcframework MapGeometry.xcframework.zip MapGeometry.xcframework || true
	                                
	                                curl -fL -o MapLayrInternal.xcframework.zip "https://cdn.attractions.io/frameworks/maplayr-ios/v0.16.1/MapLayrInternal.xcframework.zip"
	                                unzip MapLayrInternal.xcframework.zip
                                    rm MapLayrInternal.xcframework.zip
	                                
	                                curl -fL -o MapGeometry.xcframework.zip "https://cdn.attractions.io/frameworks/map-geometry-swift/v1.3.0/MapGeometry.xcframework.zip"
	                                unzip MapGeometry.xcframework.zip
	                                rm MapGeometry.xcframework.zip
	                              CMD
	
	spec.dependency          "ZIPFoundation", "~> 0.9.16"
    spec.swift_version       = '5.0'
end
