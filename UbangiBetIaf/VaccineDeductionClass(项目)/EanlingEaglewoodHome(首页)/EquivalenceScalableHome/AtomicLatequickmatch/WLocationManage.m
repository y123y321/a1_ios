
#import "WLocationManage.h"

#import <CoreLocation/CoreLocation.h>

@interface WLocationManage ()<CLLocationManagerDelegate>
{
    CLLocationManager *manager;
    MoLocationSuccess successCallBack;
    MoLocationFailed failedCallBack;
}

@end

@implementation WLocationManage


+ (WLocationManage *) sharedGpsManager {
    static WLocationManage *shared = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        shared = [[WLocationManage alloc] init];
    });
    return shared;
}

- (id)init {
    self = [super init];
    if (self) {
        manager = [[CLLocationManager alloc] init];
        manager.delegate = self;
        manager.desiredAccuracy = kCLLocationAccuracyBest;
        
        



        
        if ([manager respondsToSelector:@selector(requestWhenInUseAuthorization)]) {
            [manager requestWhenInUseAuthorization];
            [manager requestAlwaysAuthorization];
        }
        float osVersion = [[[UIDevice currentDevice] systemVersion] floatValue];
        if (osVersion >= 8) {
            [manager requestWhenInUseAuthorization];
            [manager requestAlwaysAuthorization];
        }
    }
    return self;
}

- (void) getMoLocationWithSuccess:(MoLocationSuccess)success Failure:(MoLocationFailed)failure {
    successCallBack = [success copy];
    failedCallBack = [failure copy];
    [manager stopUpdatingLocation];
    [manager startUpdatingLocation];
}


+ (void) getMoLocationWithSuccess:(MoLocationSuccess)success Failure:(MoLocationFailed)failure {
    [[WLocationManage sharedGpsManager] getMoLocationWithSuccess:success Failure:failure];
}


- (void) stop {
    [manager stopUpdatingLocation];
}

+ (void) stop {
    [[WLocationManage sharedGpsManager] stop];
}

- (void)locationManager:(CLLocationManager *)manager didUpdateLocations:(NSArray *)locations {
    for (CLLocation *loc in locations) {
        CLLocationCoordinate2D l = loc.coordinate;
        double lat = l.latitude;
        double lnt = l.longitude;
        successCallBack ? successCallBack(lat, lnt) : nil;
    }
}

- (void)locationManager:(CLLocationManager *)manager didFailWithError:(NSError *)error {
    failedCallBack ? failedCallBack(error) : nil;
    if ([error code] == kCLErrorDenied) {
        NSLog(@"访问被拒绝");
    }
    if ([error code] == kCLErrorLocationUnknown) {
        NSLog(@"无法获取位置信息");
    }
}


+ (NSArray *)latitudeStr:(NSString*)Latitude LongitudeStr:(NSString*)Longitude {
    
    
    __block NSMutableArray *arr = [NSMutableArray new];
    
    NSString* A = Latitude;
    
    NSString* B = Longitude;
    
    float a = [A floatValue];
    
    float b = [B floatValue];
    
    CLLocation* location = [[CLLocation alloc] initWithLatitude:a longitude:b];
    
    
    CLGeocoder *geocoder = [[CLGeocoder alloc]init];
    
    
    [geocoder reverseGeocodeLocation:location completionHandler:^(NSArray<CLPlacemark *> * _Nullable placemarks, NSError * _Nullable error) {
        
        for(CLPlacemark*placemark in placemarks) {
            
            
            [arr removeAllObjects];
            [arr addObject:placemark.administrativeArea];
            [arr addObject:placemark.locality];
            [arr addObject:placemark.subLocality];
        }
    }];
 
    return [arr copy];
}



@end

