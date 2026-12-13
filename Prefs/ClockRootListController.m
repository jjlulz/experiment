
#import <UIKit/UIKit.h>
#import <Preferences/PSListController.h>
#import <Preferences/PSSpecifier.h>
#import <CoreFoundation/CoreFoundation.h>
#import <notify.h>

#define PREFS_DOMAIN CFSTR("dylv.liquidassprefs")
#define RELOAD_NOTIFICATION "dylv.liquidassprefs/Reload"

@interface ClockRootListController : PSListController
@end

@implementation ClockRootListController

- (id)readPreferenceValue:(PSSpecifier *)specifier {
    NSString *key = [specifier propertyForKey:@"key"];

    CFPropertyListRef value =
        CFPreferencesCopyAppValue((__bridge CFStringRef)key, PREFS_DOMAIN);

    if (value) {
        return CFBridgingRelease(value);
    }

    return [specifier propertyForKey:@"default"];
}

- (void)setPreferenceValue:(id)value specifier:(PSSpecifier *)specifier {
    NSString *key = [specifier propertyForKey:@"key"];

    CFPreferencesSetAppValue(
        (__bridge CFStringRef)key,
        (__bridge CFPropertyListRef)value,
        PREFS_DOMAIN
    );

    CFPreferencesAppSynchronize(PREFS_DOMAIN);
    notify_post(RELOAD_NOTIFICATION);
}

- (PSSpecifier *)makeSpecifier:(NSString *)name
                           key:(NSString *)key
                          cell:(PSSpecifierCell)cell
                       default:(id)value {

    PSSpecifier *specifier =
        [PSSpecifier preferenceSpecifierNamed:name
                                        target:self
                                           set:@selector(setPreferenceValue:specifier:)
                                           get:@selector(readPreferenceValue:)
                                        detail:nil
                                          cell:cell
                                          edit:nil];

    [specifier setProperty:key forKey:@"key"];
    [specifier setProperty:value forKey:@"default"];

    return specifier;
}

- (PSSpecifier *)group:(NSString *)name footer:(NSString *)footer {
    PSSpecifier *specifier =
        [PSSpecifier preferenceSpecifierNamed:name
                                        target:nil
                                           set:NULL
                                           get:NULL
                                        detail:nil
                                          cell:PSGroupCell
                                          edit:nil];

    if (footer) {
        [specifier setProperty:footer forKey:@"footerText"];
    }

    return specifier;
}

- (NSArray *)specifiers {
    if (_specifiers) return _specifiers;

    NSMutableArray *specifiers = [NSMutableArray array];

    [specifiers addObject:
        [self group:@"LIQUID GLASS CLOCK"
              footer:@"Customize the lock-screen clock glass effect."]];

    [specifiers addObject:
        [self makeSpecifier:@"Enable Liquid Glass"
                        key:@"Global.Enabled"
                       cell:PSSwitchCell
                    default:@YES]];

    [specifiers addObject:
        [self makeSpecifier:@"Enable Clock Effect"
                        key:@"Clock.Enabled"
                       cell:PSSwitchCell
                    default:@YES]];

    [specifiers addObject:
        [self group:@"GLASS APPEARANCE"
              footer:@"Adjust the appearance of the clock glass."]];

    PSSpecifier *blur =
        [self makeSpecifier:@"Blur Amount"
                        key:@"Clock.Blur"
                       cell:PSSliderCell
                    default:@2.0];
    [blur setProperty:@0.0 forKey:@"min"];
    [blur setProperty:@20.0 forKey:@"max"];
    [specifiers addObject:blur];

    PSSpecifier *bezel =
        [self makeSpecifier:@"Glass Bezel Width"
                        key:@"Clock.BezelWidth"
                       cell:PSSliderCell
                    default:@12.0];
    [bezel setProperty:@0.0 forKey:@"min"];
    [bezel setProperty:@40.0 forKey:@"max"];
    [specifiers addObject:bezel];

    PSSpecifier *fps =
        [self makeSpecifier:@"Animation FPS"
                        key:@"Clock.FPS"
                       cell:PSSliderCell
                    default:@60.0];
    [fps setProperty:@15.0 forKey:@"min"];
    [fps setProperty:@60.0 forKey:@"max"];
    [specifiers addObject:fps];

    [specifiers addObject:
        [self group:@"VARIABLE FONT"
              footer:@"Customize the clock font when supported."]];

    [specifiers addObject:
        [self makeSpecifier:@"Enable Variable Font"
                        key:@"Clock.VariableFont.Enabled"
                       cell:PSSwitchCell
                    default:@YES]];

    PSSpecifier *weight =
        [self makeSpecifier:@"Font Weight"
                        key:@"Clock.VariableFont.Weight"
                       cell:PSSliderCell
                    default:@750.0];
    [weight setProperty:@100.0 forKey:@"min"];
    [weight setProperty:@900.0 forKey:@"max"];
    [specifiers addObject:weight];

    PSSpecifier *width =
        [self makeSpecifier:@"Font Width"
                        key:@"Clock.VariableFont.Width"
                       cell:PSSliderCell
                    default:@100.0];
    [width setProperty:@50.0 forKey:@"min"];
    [width setProperty:@200.0 forKey:@"max"];
    [specifiers addObject:width];

    [specifiers addObject:
        [self group:@"DATE FORMAT"
              footer:@"Use NSDateFormatter format syntax."]];

    [specifiers addObject:
        [self makeSpecifier:@"Enable Custom Date Format"
                        key:@"Lockscreen.Clock.DateFormat.Enabled"
                       cell:PSSwitchCell
                    default:@YES]];

    PSSpecifier *date =
        [self makeSpecifier:@"Date Format"
                        key:@"Lockscreen.Clock.DateFormat.Format"
                       cell:PSEditTextCell
                    default:@"EEEE, MMMM d"];

    [specifiers addObject:date];

    _specifiers = [specifiers copy];
    return _specifiers;
}

@end
