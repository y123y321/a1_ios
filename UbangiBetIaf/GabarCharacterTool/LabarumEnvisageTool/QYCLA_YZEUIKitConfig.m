
#import "QYCLA_YZEUIKitConfig.h"
#import "QYCLA_FaceView.h"
#import "QYCLA_amrFileCodec.h"
#import "QYCLA_CZHFileManager.h"
#import "QYCLA_CZHFileTool.h"
@interface QYCLA_YZEUIKitConfig ()

@property (nonatomic, strong) dispatch_queue_t qyParm_decodeResourceQueue;

@property (nonatomic, strong) NSMutableDictionary *qyParm_headerGifCache;
@property (nonatomic, strong) dispatch_queue_t qyParm_decodeHeaderGifQueue;

@property (nonatomic, strong) NSMutableDictionary *qyParm_faceCache;
@property (nonatomic, strong) dispatch_queue_t qyParm_decodeFaceQueue;

@property (nonatomic, strong) NSMutableDictionary *qyParm_audioAnimatedCache;
@property (nonatomic, strong) dispatch_queue_t qyParm_decodeAudioAnimatedQueue;

@property (nonatomic, strong) NSMutableDictionary *qyParm_timelineAudioAnimatedCache;
@property (nonatomic, strong) dispatch_queue_t qyParm_decodeTimelineAudioAnimatedQueue;
@end


static NSString * const kbudn1 = @"QYCLA_Face.bundle/emoji/emoji";
static NSString * const kbudn2 = @"QYCLA_GIFHeaderRefresh.bundle";
static NSString * const kbudn3 = @"QYCLA_Timeline_voice_animated_skill.bundle";
static NSString * const kbudn4 = @"QYCLA_Timeline_voice_animated.bundle";

@implementation QYCLA_YZEUIKitConfig
- (id)init
{
    self = [super init];
    if(self){
        _qyParm_decodeResourceQueue = dispatch_queue_create("tuikit.decoderesourcequeue", DISPATCH_QUEUE_SERIAL);
        _qyParm_decodeFaceQueue = dispatch_queue_create("tuikit.decodefacequeue", DISPATCH_QUEUE_SERIAL);
        _qyParm_faceCache = [NSMutableDictionary dictionary];
        
        _qyParm_decodeHeaderGifQueue = dispatch_queue_create("tuikit.decodeheadergifqueue", DISPATCH_QUEUE_SERIAL);
        _qyParm_headerGifCache = [NSMutableDictionary dictionary];
        
   
        
        _qyParm_decodeTimelineAudioAnimatedQueue = dispatch_queue_create("tuikit.decodeTimelineAudioAnimatedqueue", DISPATCH_QUEUE_SERIAL);
        _qyParm_timelineAudioAnimatedCache = [NSMutableDictionary dictionary];
    }
    return self;
}

+ (id)qyParm_defaultConfig
{
    QYCLA_YZEUIKitConfig *config = [[QYCLA_YZEUIKitConfig alloc] init];
    if(config){
        config.qyParm_msgCountPerRequest = 20;
        [config defaultFace];
        [config defaultGifHeaderCache];
        [config defaultTimelineAudioAnimatedCache];
        [config defaultTimelineImageBySkill];

        [config qyFunc_defaultMusic];
    }
    return config;
}

- (void)defaultFace
{
    NSMutableArray *qyParm_faceGroups = [NSMutableArray array];
    NSMutableArray *emojiFaces = [NSMutableArray array];
    
    
    NSArray *emojis = [NSArray arrayWithContentsOfFile:[[NSBundle mainBundle] pathForResource:kbudn1 ofType:kHMD("plist")]];


    for (NSDictionary *dic in emojis) {
        YZEFaceCellData *data = [[YZEFaceCellData alloc] init];
        NSString *name = [dic objectForKey:kHMD("face_name")];

        NSString *path = [NSString stringWithFormat:@"emoji/%@", name];
        data.name = name;
        data.path = TUIKitFace(path);
        [self addFaceToCache:data.path];
        [emojiFaces addObject:data];
    }
    if(emojiFaces.count != 0){
        YZEFaceGroup *emojiGroup = [[YZEFaceGroup alloc] init];
        emojiGroup.qyParm_groupIndex = 0;
        emojiGroup.qyParm_groupPath = TUIKitFace(kHMD("emoji/"));

        emojiGroup.qyParm_faces = emojiFaces;
        emojiGroup.rowCount = 3;
        emojiGroup.itemCountPerRow = 8;
        emojiGroup.needBackDelete = YES;
        emojiGroup.qyParm_menuPath = TUIKitFace(kHMD("emoji/menu"));

        [self addFaceToCache:emojiGroup.qyParm_menuPath];
        [qyParm_faceGroups addObject:emojiGroup];
        [self addFaceToCache:TUIKitFace(kHMD("del_normal"))];
    }
    _qyParm_faceGroups = qyParm_faceGroups;
    
    //缓存其他的图片
    [self addFaceToCache:@"gif/gif33"];
    [self addFaceToCache:@"gif/gif34"];

//    [self addFaceToCache:@"gif/gif35"];
//    [self addFaceToCache:@"gif/gif36"];
//    [self addFaceToCache:@"gif/gif37"];
//    [self addFaceToCache:@"gif/gif38"];
//    [self addFaceToCache:@"gif/gif39"];

}



- (void)defaultGifHeaderCache {
    
    NSString *basePath = [[NSBundle mainBundle].bundlePath stringByAppendingPathComponent:kbudn2];
    NSArray *array = [[NSFileManager defaultManager] subpathsAtPath:basePath];
    
    NSStringCompareOptions comparisonOptions = NSCaseInsensitiveSearch|NSNumericSearch|
    NSWidthInsensitiveSearch|NSForcedOrderingSearch;
    NSComparator sort = ^(NSString *obj1,NSString *obj2){
        NSRange range = NSMakeRange(0,obj1.length);
        return [obj1 compare:obj2 options:comparisonOptions range:range];
    };
    
    NSArray *qyParm_resultArray = [array sortedArrayUsingComparator:sort];
    
    self.qyParm_headerGifArray = [NSMutableArray array];
    
    for (NSString *string in qyParm_resultArray) {
        
        NSString *giftImagePath = [basePath stringByAppendingPathComponent:string];
        
        [self addGifHeaderToCache:giftImagePath];
        
        [self.qyParm_headerGifArray addObject:giftImagePath];
    }
    
}

- (void)addGifHeaderToCache:(NSString *)path
{
    __weak typeof(self) ws = self;

    
    [QYCLA_YZEHelper qyParm_asyncDecodeImage:path queue:_qyParm_decodeHeaderGifQueue complete:^(NSString *key, UIImage *image) {
        [ws.qyParm_headerGifCache setValue:image forKey:key];
    }];
}


- (UIImage *)getGifHeaderFromCache:(NSString *)path
{
    if(path.length == 0){
        return nil;
    }
    UIImage *image = [_qyParm_headerGifCache objectForKey:path];
    if(!image){
        image = [UIImage imageNamed:path];
    }
    return image;
}


- (void)defaultTimelineImageBySkill {
    
    NSString *basePath = [[NSBundle mainBundle].bundlePath stringByAppendingPathComponent:kbudn3];


    
    NSArray *array = [[NSFileManager defaultManager] subpathsAtPath:basePath];
    
    
    NSStringCompareOptions comparisonOptions = NSCaseInsensitiveSearch|NSNumericSearch|
    NSWidthInsensitiveSearch|NSForcedOrderingSearch;
    NSComparator sort = ^(NSString *obj1,NSString *obj2){
        NSRange range = NSMakeRange(0,obj1.length);
        return [obj1 compare:obj2 options:comparisonOptions range:range];
    };
    
    NSArray *qyParm_resultArray = [array sortedArrayUsingComparator:sort];
    
    self.qyParm_timeLineAudioAnimatedArrayBySkill = [NSMutableArray array];
    
    for (NSString *string in qyParm_resultArray) {
        NSString *imagePath = [basePath stringByAppendingPathComponent:string];
        [self.qyParm_timeLineAudioAnimatedArrayBySkill addObject:imagePath];
    }
}


- (UIImage *)getAudioAnimatedFromCache:(NSString *)path
{
    if(path.length == 0){
        return nil;
    }
    UIImage *image = [_qyParm_audioAnimatedCache objectForKey:path];
    if(!image){
        image = [UIImage imageNamed:path];
    }
    return image;
}


- (void)defaultTimelineAudioAnimatedCache {
    
    NSString *basePath = [[NSBundle mainBundle].bundlePath stringByAppendingPathComponent:kbudn4];


    
    NSArray *array = [[NSFileManager defaultManager] subpathsAtPath:basePath];
    
    
    NSStringCompareOptions comparisonOptions = NSCaseInsensitiveSearch|NSNumericSearch|
    NSWidthInsensitiveSearch|NSForcedOrderingSearch;
    NSComparator sort = ^(NSString *obj1,NSString *obj2){
        NSRange range = NSMakeRange(0,obj1.length);
        return [obj1 compare:obj2 options:comparisonOptions range:range];
    };
    
    NSArray *qyParm_resultArray = [array sortedArrayUsingComparator:sort];
    
    self.qyParm_timeLineAudioAnimatedArray = [NSMutableArray array];
    
    for (NSString *string in qyParm_resultArray) {
        
        NSString *imagePath = [basePath stringByAppendingPathComponent:string];
        
        [self addTimelineAudioAnimatedToCache:imagePath];
        
        [self.qyParm_timeLineAudioAnimatedArray addObject:imagePath];
    }
    
}

- (void)addTimelineAudioAnimatedToCache:(NSString *)path
{
    __weak typeof(self) ws = self;
    
    
    [QYCLA_YZEHelper qyParm_asyncDecodeImage:path queue:_qyParm_decodeTimelineAudioAnimatedQueue complete:^(NSString *key, UIImage *image) {
        [ws.qyParm_timelineAudioAnimatedCache setValue:image forKey:key];
    }];
}

- (UIImage *)getTimelineAudioAnimatedFromCache:(NSString *)path
{
    if(path.length == 0){
        return nil;
    }
    UIImage *image = [_qyParm_timelineAudioAnimatedCache objectForKey:path];
    if(!image){
        image = [UIImage imageNamed:path];
    }
    return image;
}










- (void)addFaceToCache:(NSString *)path
{
    __weak typeof(self) ws = self;

    
    [QYCLA_YZEHelper qyParm_asyncDecodeImage:path queue:_qyParm_decodeFaceQueue complete:^(NSString *key, UIImage *image) {
        [ws.qyParm_faceCache setValue:image forKey:key];
    }];
}

- (UIImage *)getFaceFromCache:(NSString *)path
{
    if(path.length == 0){
        return nil;
    }
    UIImage *image = [_qyParm_faceCache objectForKey:path];
    if(!image){
        image = [UIImage imageNamed:path];
    }
    return image;
}


- (void)qyFunc_defaultMusic {
    
    
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    
    if (musicModel == nil) {
        
        QYCLA_MyMusicModel *musicModel = [[QYCLA_MyMusicModel alloc] init];;
        musicModel.captureVolume = 100;
        musicModel.currentVolume = 60;
        musicModel.currentMusicName = @"";




        musicModel.currentMusicPath = @"";




        musicModel.sortType = YZEMyMusicSortCycle;
        
        [QYCLA_UserDefaults qyFunc_storeMusicModel:musicModel];
    }
    
    
    
}




@end
