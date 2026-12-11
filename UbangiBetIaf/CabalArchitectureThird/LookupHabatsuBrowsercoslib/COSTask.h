
#import <Foundation/Foundation.h>





@interface COSTask : NSObject<NSCoding>


@property (nonatomic, assign, readonly)    int64_t               taskId;

@end





@interface COSUploadTask : COSTask <NSCoding>




@property (nonatomic, strong)    NSString *filePath;



@property (nonatomic, strong)    NSString *bucket;



@property (nonatomic, strong, readwrite)    NSString    *fileName;



@property (nonatomic, strong)    NSString *sign;



@property (nonatomic, strong)    NSString *directory;



@property (nonatomic, strong)    NSString *attrs;

@end



@interface COSObjectPutTask : COSUploadTask <NSCoding>
@property (nonatomic, assign)    BOOL  insertOnly;
@property (nonatomic, assign)    BOOL  multipartUpload;
@property (nonatomic, copy)      NSString* cosMetaMagicContext;




-(instancetype)init;




- (instancetype)initWithPath:(NSString *)filePath
                        sign:(NSString*)sign
                      bucket:(NSString *)bucket
                    fileName:(NSString *)fileName
             customAttribute:(NSString *)attrs
             uploadDirectory:(NSString*)directory
                  insertOnly:(BOOL)insert;


@end


@interface COSObjectMultipartPutTask : COSUploadTask <NSCoding>

@property (nonatomic, assign)    BOOL  insertOnly;
@property (nonatomic, copy)  NSString* cosMetaMagicContext;


-(instancetype)init;




- (instancetype)initWithPath:(NSString *)filePath
                        sign:(NSString*)sign
                      bucket:(NSString *)bucket
                    fileName:(NSString *)fileName
             customAttribute:(NSString *)attrs
             uploadDirectory:(NSString*)directory
                  insertOnly:(BOOL)insert;

@end


@interface COSObjectMultipartResumePutTask : COSUploadTask <NSCoding>

@property (nonatomic, assign)    BOOL  insertOnly;




- (instancetype)initWithPath:(NSString *)filePath
                        sign:(NSString*)sign
                      bucket:(NSString *)bucket
                    fileName:(NSString *)fileName
             customAttribute:(NSString *)attrs
             uploadDirectory:(NSString*)directory
                  insertOnly:(BOOL)insert;

@end




@interface COSCommandTask : COSUploadTask




@property (nonatomic, readonly)    NSString  *commandURL;





- (instancetype)initWithURL:(NSString *)commandURL;





- (instancetype)initWithFile:(NSString *)fileName
                      bucket:(NSString *)bucket
                   directory:(NSString*)dir
                        sign:(NSString *)sign;

@end




@interface COSObjectDeleteCommand : COSCommandTask

@end



typedef NS_ENUM(NSInteger, COSFileAuthorityType)
{
    


    eInvalidFileAuth = 0,
    


    eWRPrivateFileAuth = 1,
    


    eWPrivateRPublicFileAuth = 2,
};




@interface COSObjectUpdateCommand : COSCommandTask

@property(nonatomic,assign) COSFileAuthorityType authorityType;
@property(nonatomic,strong) NSDictionary * customHeader;





@end






@interface COSObjectMetaCommand : COSCommandTask







@end








@interface COSCreateDirCommand : COSCommandTask






- (instancetype) initWithDir:(NSString*)dir
                       bucket:(NSString*)bucket
                         sign:(NSString*)sign
              attribute:(NSString*)attrs;
@end




@interface COSListDirCommand: COSCommandTask




@property(nonatomic,assign) NSUInteger num;




@property(nonatomic,strong) NSString *pageContext;




@property(nonatomic,strong) NSString *prefix;




- (instancetype) initWithDir:(NSString*)path
                       bucket:(NSString*)bucket
                      prefix: (NSString *)prefix
                         sign:(NSString*)sign
                       number:(NSUInteger)num
                  pageContext:(NSString*)context;
@end





@interface COSUpdateDirCommand: COSCommandTask




- (instancetype) initWithDir:(NSString*)path
                      bucket:(NSString*)bucket
                        sign:(NSString*)sign
                   attribute:(NSString*)attrs;
@end




@interface COSDirmMetaCommand : COSCommandTask





- (instancetype) initWithDir:(NSString*)path
                       bucket:(NSString*)bucket
                         sign:(NSString*)sign;
@end




@interface COSBucketMetaCommand : COSCommandTask





- (instancetype) initWithBucket:(NSString*)bucket
                           sign:(NSString*)sign;
@end





@interface COSBucketAclCommand : COSCommandTask





- (instancetype) initWithBucket:(NSString*)bucket
                           sign:(NSString*)sign;
@end




@interface COSDeleteDirCommand : COSCommandTask




- (instancetype) initWithDir:(NSString*)path
                       bucket:(NSString*)bucket
                        sign:(NSString*)sign;

@end


@interface COSObjectGetTask : COSUploadTask <NSCoding>

-(instancetype)init;




- (instancetype)initWithUrl:(NSString *)filePath;

@end




@interface COSTaskRsp : NSObject



@property (nonatomic, assign)    int                    retCode;



@property (nonatomic, strong)    NSString               *descMsg;

@property (nonatomic, strong)    NSDictionary           *data;



@property (nonatomic, strong)    NSDictionary           *fileData;

@property (nonatomic, copy)      NSString               *vid;

@end





@interface COSObjectUploadTaskRsp : COSTaskRsp




@property (nonatomic, strong)    NSString               *acessURL;



@property (nonatomic, strong)    NSString               *sourceURL;



@property (nonatomic, strong)    NSString               *httpsURL;




@property (nonatomic, copy)      NSString               *objectURL;

@end




@interface COSObjectDeleteTaskRsp : COSTaskRsp

@end




@interface COSObjectUpdateTaskRsp : COSTaskRsp

@end




@interface COSObjectMetaTaskRsp : COSTaskRsp



@end



@interface COSDirMetaTaskRsp : COSTaskRsp



@end





@interface COSCreatDirTaskRsp : COSTaskRsp



@end




@interface COSUpdateDirTaskRsp : COSTaskRsp



@end




@interface COSdeleteDirTaskRsp : COSTaskRsp



@end





@interface COSBucketMetaRsp : COSTaskRsp



@end




@interface COSBucketAclRsp : COSTaskRsp




@property (nonatomic, strong)    NSString           *authority;

@end





@interface COSDirListTaskRsp : COSTaskRsp




@property (nonatomic, strong)    NSString         *context;



@property (nonatomic, strong)    NSString         *listover;



@property (nonatomic, strong)    NSArray          *infos;
@end




@interface COSGetObjectTaskRsp : COSTaskRsp




@property (nonatomic, strong)    NSMutableData         *object;
@end


