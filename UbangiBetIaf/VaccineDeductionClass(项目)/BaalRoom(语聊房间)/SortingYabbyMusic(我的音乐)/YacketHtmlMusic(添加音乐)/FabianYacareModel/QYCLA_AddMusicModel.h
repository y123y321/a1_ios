



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_ServerMusicModel : NSObject

@property (nonatomic , copy) NSString              * music_source_id;
@property (nonatomic , copy) NSString              * upload_user_name;
@property (nonatomic , copy) NSString              * music_source_url;
@property (nonatomic , copy) NSString              * music_source_size;
@property (nonatomic , copy) NSString              * music_source_title;
@property (nonatomic , copy) NSString              * added;

@end


@interface QYCLA_AddMusicModel : NSObject

@property (nonatomic, assign) NSInteger size;


@property (nonatomic, copy) NSString *musicName;
@property (nonatomic, copy) NSString *musicPath;
@property (nonatomic, assign) BOOL cannotDelete;
@property (nonatomic, assign) BOOL isAdd;
@property (nonatomic, assign) BOOL isSelect;

@property (nonatomic, assign) BOOL isUpload;

@property (nonatomic, assign) BOOL liveIsSelect;

@property (nonatomic, assign) BOOL inDownload;


@property (nonatomic, copy) NSString *upload_user_name;
@property (nonatomic, copy) NSString *music_source_size;
@property (nonatomic , copy) NSString              * music_source_url;
@property (nonatomic , copy) NSString              * music_source_id;

@end

NS_ASSUME_NONNULL_END
