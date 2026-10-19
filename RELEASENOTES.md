## 0.22.0








* add MullePropertyListYAMLFormat to the list of supported property list formats
* note that YAML parsing requires the optional MulleObjCPlistYAMLFoundation dependency



* add MullePropertyListYAMLFormat to the list of supported property list formats
* note that YAML parsing requires the optional MulleObjCPlistYAMLFoundation dependency



feature: add YAML property list format identifier

* new MullePropertyListYAMLFormat (4) enum value for reading YAML property lists (requires MulleObjCPlistYAMLFoundation)
* MulleStringFromPropertListFormatString now returns "YAML" for the new format
* format validation accepts MullePropertyListYAMLFormat
* added roundtrip test covering OpenStep scalar/pod type handling


### 0.21.2

Various small improvements

### 0.21.1

Various small improvements
