



#import <Foundation/Foundation.h>
#import "COSTask.h"




typedef void (^COSUploadCompletionHandler)(COSTaskRsp *resp, NSDictionary *context);




typedef void (^COSUploadProgressHandler)(int64_t bytesWritten,
                                         int64_t totalBytesWritten,
                                         int64_t totalBytesExpectedToWrite);


typedef void (^COSDownloadProgressHandler)(int64_t receiveLength,int64_t contentLength);




typedef void (^COSCommandCompletionHandler)(COSTaskRsp *resp);


@class COSUploadTaskQueue;
@interface COSClient : NSObject
{
    @private
     NSMutableDictionary * _resumeDictionary;
     COSUploadTaskQueue * _fileLocalQueue;
     NSOperationQueue * _fileUploadQueue;
     NSOperationQueue * _commandUploadQueue;
     NSMutableArray * _commandLocalQueue;
}

@property(nonatomic,strong) COSUploadCompletionHandler completionHandler;
@property(nonatomic,strong) COSUploadProgressHandler progressHandler ;
@property(nonatomic,strong) COSCommandCompletionHandler commandCompletionHandler ;
@property(nonatomic,strong) COSDownloadProgressHandler downloadProgressHandler ;

@property (nonatomic, strong) NSString   *region;



@property (nonatomic, strong) NSString  *serviceHostSubfix;
@property (nonatomic, strong) NSString   *log;



+ (NSString *)version;




-(void)openHTTPSrequset:(BOOL)open;




+ (void)openLog:(BOOL)open;




-(void)setMultipartSliceSzie:(int64_t)size;



-(void)setConcurrentCount:(NSInteger)c;


-(NSMutableDictionary *)listResumeTask;




- (instancetype)initWithAppId:(NSString*)appId  withRegion:(NSString *)region;





- (BOOL)putObject:(COSObjectPutTask *)task;

-(BOOL)putObjectMultipart:(COSObjectMultipartPutTask *)task;





- (BOOL)ObjectResumePutMultipart:(COSObjectMultipartResumePutTask *)task;




- (BOOL)getObject:(COSObjectGetTask *)command;




- (BOOL)deleteObject:(COSObjectDeleteCommand *)command;




- (BOOL)getObjectMetaData:(COSObjectMetaCommand *)command;




- (BOOL)updateObject:(COSObjectUpdateCommand *)command;




- (BOOL)createDir:(COSCreateDirCommand *)command;




- (BOOL)listDir:(COSListDirCommand *)command;




-(BOOL)updateDir:(COSUpdateDirCommand *)command;




- (BOOL)removeDir:(COSDeleteDirCommand *)command;




- (BOOL)getDirMetaData:(COSDirmMetaCommand *)command;




- (BOOL)headBucket:(COSBucketMetaCommand *)command;




- (BOOL)getBucketAcl:(COSBucketAclCommand *)command;





- (BOOL)cancel:(int64_t)taskId;





- (BOOL)pause:(int64_t)taskId;




- (void)resume:(int64_t)taskId;


@end
