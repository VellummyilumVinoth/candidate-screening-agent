import ballerinax/ai.anthropic;
import ballerinax/googleapis.calendar;
import ballerinax/googleapis.gmail;
import ballerinax/googleapis.sheets;

const string GOOGLE_OAUTH_REFRESH_URL = "https://oauth2.googleapis.com/token";

final anthropic:ModelProvider anthropicModelprovider = check new (anthropicApiKey, anthropic:CLAUDE_HAIKU_5_5);
final sheets:Client sheetsClient = check new ({auth: {clientId: googleClientId, clientSecret: googleClientSecret, refreshToken: googleRefreshToken, refreshUrl: GOOGLE_OAUTH_REFRESH_URL}});
final calendar:Client calendarClient = check new ({auth: {clientId: googleClientId, clientSecret: googleClientSecret, refreshToken: googleRefreshToken, refreshUrl: GOOGLE_OAUTH_REFRESH_URL}});
final gmail:Client gmailClient = check new ({auth: {clientId: googleClientId, clientSecret: googleClientSecret, refreshToken: googleRefreshToken, refreshUrl: GOOGLE_OAUTH_REFRESH_URL}});
