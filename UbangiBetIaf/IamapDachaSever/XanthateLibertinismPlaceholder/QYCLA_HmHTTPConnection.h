
#import <HTTPConnection.h>



@class MultipartFormDataParser;
@interface QYCLA_HmHTTPConnection : HTTPConnection {
    MultipartFormDataParser *qyParm_parser;
    NSFileHandle *storeFile;
    NSMutableArray *uploadedFiles;
}

@property(nonatomic, copy) NSString *filePath;

@end
