#import <MulleObjCPlistFoundation/MulleObjCPlistFoundation.h>


static void   show( NSString *label, BOOL value)
{
   mulle_printf( "%s=%d\n", [label UTF8String], (int) value);
}


static id   decode( id value, NSPropertyListFormat format)
{
   NSData   *data;
   id       decoded;

   data = [NSPropertyListSerialization dataFromPropertyList:value
                                                      format:format
                                            errorDescription:NULL];
   if( ! data)
      return( nil);

   decoded = [NSPropertyListSerialization propertyListFromData:data
                                              mutabilityOption:NSPropertyListImmutable
                                                        format:NULL
                                              errorDescription:NULL];
   return( decoded);
}


int   main( int argc, char *argv[])
{
   NSDictionary   *dictionary;
   NSData         *dataValue;
   id             decoded;

   dataValue  = [NSData dataWithBytes:"xy" length:2];
   dictionary = @{ @"n": [NSNumber numberWithInt:1848],
                   @"b": [NSNumber numberWithBool:YES],
                   @"s": @"hello",
                   @"d": dataValue };

   // OpenStep has no scalar types, numbers come back as strings, while
   // the plist-native types (string, data) survive
   decoded = decode( dictionary, NSPropertyListOpenStepFormat);
   show( @"openstep-decoded", decoded != nil);
   show( @"openstep-number-is-string",
         [[decoded objectForKey:@"n"] isKindOfClass:[NSString class]]);
   show( @"openstep-boolean-is-string",
         [[decoded objectForKey:@"b"] isKindOfClass:[NSString class]]);
   show( @"openstep-string",
         [[decoded objectForKey:@"s"] isEqualToString:@"hello"]);
   show( @"openstep-data",
         [[decoded objectForKey:@"d"] isKindOfClass:[NSData class]]
         && [[decoded objectForKey:@"d"] isEqualToData:dataValue]);

   return( 0);
}
