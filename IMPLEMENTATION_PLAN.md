# План разработки TrAI

## 1. Цель проекта

TrAI - демонстрационное iOS-приложение для презентации проекта по английскому. Приложение должно показать идею AI-powered travel planning: пользователь быстро отвечает на вопросы, получает красивый маршрут по Токио на Apple Map и может "изменять" поездку через чат.

В текущей версии backend, Claude API, база данных, авторизация и реальные сетевые запросы не нужны. Для презентации приложение должно работать полностью локально: маршруты, места, ответы чата и изменения маршрута будут заранее подготовлены и захардкожены.

Главная цель - сделать убедительную, стабильную и визуально эффектную демо-версию, которая выглядит как настоящий AI travel planner, но не зависит от интернета, сервера и внешних API, кроме стандартного MapKit.

## 2. Основные требования

### 2.1. Технические требования

- SwiftUI.
- Swift.
- MapKit / Apple Maps.
- Архитектура View - ViewModel.
- Навигация через отдельный Router.
- Полностью локальные данные.
- Без backend.
- Без авторизации.
- Без базы данных.
- Без реальных AI-запросов.
- Без Google Places, Unsplash, Claude API, SSE и PostgreSQL.
- Поддержка красивого презентационного сценария без риска сетевых ошибок.

### 2.2. Презентационные требования

- Приложение должно визуально поддерживать историю из презентации:
  - short onboarding;
  - personalized itinerary;
  - route on map;
  - day-by-day plan;
  - place cards;
  - chat-based refinement.
- Пользовательский путь должен быть простым и понятным для демонстрации на уроке.
- Все действия должны выглядеть как "AI updates the itinerary", даже если внутри используются заранее подготовленные данные.
- Нужны заранее продуманные фразы для демонстрации чата, чтобы на презентации можно было красиво показать изменение маршрута.

## 3. Предлагаемый пользовательский сценарий

### 3.1. Старт

Пользователь открывает приложение и видит welcome screen:

- название TrAI;
- короткий tagline, например: "Plan your trip in one conversation";
- кнопку `Start planning`;
- визуальный акцент на путешествиях, карте и AI.

### 3.2. Onboarding wizard

Пользователь проходит короткий wizard из вопросов, взятых из презентации:

1. Where?
   - Для демо основной вариант: Tokyo, Japan.
   - Можно сделать поле/карточку выбора, но фактически маршрут будет только по Токио.
   - делаем поле, но фактически мы будем вводить именно Tokyo

2. When?
   - Например: 3 days in June.
   - Можно выбрать длительность: 1 day / 2 days / 3 days.
   - Для первого релиза достаточно одного заранее выбранного варианта.
   - тут нужно сделать 2 datePicker но фактически у нас будет один вариант, который сделаю

3. Who?
   - Solo.
   - Couple.
   - Friends.
   - Family.

4. Interests?
   - Food.
   - Culture.
   - Anime.
   - Shopping.
   - Nature.
   - Night views.

5. Travel style?
   - Relaxed.
   - Balanced.
   - Intensive.

6. Special wishes?
   - Текстовое поле, например: "I want local food and beautiful photo spots".

На первом этапе ответы могут не влиять на маршрут или влиять минимально. Главное - создать ощущение персонализации.

### 3.3. Loading / AI generation screen

После onboarding показывается экран генерации:

- анимация/индикатор;
- текстовые стадии:
  - "Reading your preferences...";
  - "Finding the best places in Tokyo...";
  - "Building your route...";
  - "Optimizing walking time...";
  - "Preparing your itinerary...";
- после короткой задержки приложение переходит к экрану маршрута.

Это заменяет backend streaming / Claude API из презентации.

### 3.4. Main trip screen

Основной экран должен быть центральной частью приложения:

- карта Tokyo с пинами мест;
- линия маршрута для выбранного дня;
- переключатель дней;
- нижняя панель с карточками мест;
- summary поездки:
  - day title;
  - estimated budget;
  - walking/transit time;
  - number of places;
- кнопка открытия чата.

Пример первого маршрута:

Day 1: Classic Tokyo

- Shibuya Crossing.
- Meiji Shrine.
- Harajuku Takeshita Street.
- Omotesando.
- Tokyo Tower.
- Roppongi Hills / Tokyo City View.

Day 2: Culture and Food

- Asakusa Senso-ji.
- Nakamise Street.
- Ueno Park.
- Akihabara.
- Ginza.

Day 3: Modern Tokyo

- Tsukiji Outer Market.
- TeamLab Planets.
- Odaiba.
- Rainbow Bridge view.
- Shinjuku evening area.

### 3.5. Place details

При нажатии на карточку или pin можно показывать экран/BottomSheet с деталями:

- название места;
- категория;
- короткое описание на английском;
- время посещения;
- примерный бюджет;
- длительность остановки;
- почему это место подходит пользователю;
- кнопка `Show on map` или фокусировка карты.

На первом этапе можно сделать bottom sheet вместо отдельного экрана.

### 3.6. Chat-based refinement

Пользователь открывает чат и пишет запрос. Реального AI нет, поэтому нужно сделать заранее подготовленные сценарии.

Идея: приложение распознает несколько ключевых запросов и заменяет текущий itinerary на заранее подготовленную версию.

Примеры демо-команд:

1. "Make it more focused on anime and gaming"
   - Маршрут обновляется:
     - добавляется больше Akihabara;
     - добавляется Ikebukuro / Sunshine City;
     - добавляется Nakano Broadway;
     - часть культурных мест убирается.

2. "Make the trip cheaper"
   - Маршрут обновляется:
     - меньше платных смотровых площадок;
     - больше парков, районов и street food;
     - бюджет снижается.

3. "Add more food places"
   - Маршрут обновляется:
     - Tsukiji Outer Market;
     - Ameyoko Market;
     - ramen street / local food stops;
     - dessert/cafe stop.

4. "I want less walking"
   - Маршрут обновляется:
     - меньше точек в день;
     - места группируются по районам;
     - показывается lower walking time.

5. "Add night views"
   - Маршрут обновляется:
     - Tokyo Tower;
     - Shibuya Sky;
     - Roppongi Hills;
     - Odaiba night view.

Если пользователь пишет другой текст, приложение может ответить универсально:

"I updated your Tokyo plan to better match your request."

И применить один из заранее выбранных сценариев или оставить маршрут без изменений.

## 4. Архитектура приложения

### 4.1. Общая схема

Приложение стоит разделить на слои:

- `App` - точка входа.
- `Navigation` - router и route enum.
- `Models` - структуры данных маршрута, мест, сообщений чата и onboarding.
- `Data` - hardcoded demo data.
- `ViewModels` - состояние экранов и бизнес-логика.
- `Views` - SwiftUI экраны и компоненты.
- `Services` - локальные сервисы для генерации демо-маршрута и обработки чата.
- `DesignSystem` - цвета, отступы, шрифты и переиспользуемые компоненты.

### 4.2. Предлагаемая структура файлов

```text
TrAI/
  TrAIApp.swift
  App/
    AppRouter.swift
    AppRoute.swift
  Models/
    Trip.swift
    TripDay.swift
    Place.swift
    ChatMessage.swift
    OnboardingAnswer.swift
    TravelStyle.swift
    Interest.swift
  Data/
    TokyoDemoData.swift
    ChatDemoScenarios.swift
  Services/
    DemoTripService.swift
    DemoChatService.swift
    RouteBuilder.swift
  ViewModels/
    WelcomeViewModel.swift
    OnboardingViewModel.swift
    LoadingViewModel.swift
    TripViewModel.swift
    ChatViewModel.swift
  Views/
    Welcome/
      WelcomeView.swift
    Onboarding/
      OnboardingView.swift
      OnboardingStepView.swift
    Loading/
      TripGenerationView.swift
    Trip/
      TripView.swift
      TripMapView.swift
      DaySelectorView.swift
      PlaceCardView.swift
      PlaceDetailsView.swift
      TripSummaryView.swift
    Chat/
      ChatView.swift
      ChatBubbleView.swift
      ChatSuggestionView.swift
    Components/
      PrimaryButton.swift
      CardContainer.swift
      TagView.swift
      SectionHeaderView.swift
    DesignSystem/
      AppColors.swift
      AppSpacing.swift
      AppTypography.swift
```

Структура может быть скорректирована во время разработки, но важно сохранить разделение View - ViewModel и не складывать всю логику в `ContentView`.

## 5. Модели данных

### 5.1. Trip

`Trip` должен хранить:

- id;
- destination;
- title;
- subtitle;
- days;
- totalBudget;
- currentVariant;
- generatedSummary.

### 5.2. TripDay

`TripDay` должен хранить:

- id;
- dayNumber;
- title;
- shortDescription;
- places;
- estimatedBudget;
- estimatedWalkingTime;
- routeColor.

### 5.3. Place

`Place` должен хранить:

- id;
- name;
- category;
- description;
- coordinate;
- arrivalTime;
- duration;
- estimatedCost;
- imageName или systemImageName;
- tags;
- reasonToVisit;
- mapsSearchQuery.

На первом этапе изображения можно заменить градиентами, SF Symbols или локальными placeholder-карточками. Позже можно добавить реальные ассеты.

### 5.4. ChatMessage

`ChatMessage` должен хранить:

- id;
- role: user / assistant;
- text;
- date;
- appliedScenarioId;
- isTyping.

### 5.5. OnboardingAnswer

`OnboardingAnswer` должен хранить:

- destination;
- dates/duration;
- companions;
- selectedInterests;
- travelStyle;
- specialWishes.

## 6. Router и навигация

### 6.1. AppRoute

Нужен enum маршрутов приложения:

```swift
enum AppRoute: Hashable {
    case welcome
    case onboarding
    case generating
    case trip
    case chat
    case placeDetails(Place.ID)
}
```

Точный enum может измениться, потому что `placeDetails` может быть не отдельным экраном, а sheet.

### 6.2. AppRouter

`AppRouter` должен быть `ObservableObject` и хранить:

- navigation path;
- selected sheet;
- методы:
  - `startOnboarding()`;
  - `showGeneration()`;
  - `showTrip()`;
  - `showChat()`;
  - `showPlaceDetails(_:)`;
  - `goBack()`;
  - `reset()`.

В `TrAIApp` или root view router должен прокидываться через `environmentObject`.

## 7. ViewModel слой

### 7.1. OnboardingViewModel

Отвечает за:

- текущий шаг wizard;
- выбранные ответы;
- валидацию шага;
- переходы `next` / `back`;
- формирование `OnboardingAnswer`.

### 7.2. LoadingViewModel

Отвечает за:

- список loading stages;
- текущий stage;
- имитацию генерации через `Task.sleep`;
- создание trip через `DemoTripService`;
- переход на главный экран после генерации.

### 7.3. TripViewModel

Отвечает за:

- текущий trip;
- выбранный день;
- выбранное место;
- регион карты;
- список annotations;
- route polyline;
- применение обновленного маршрута после чата;
- расчет summary для экрана.

### 7.4. ChatViewModel

Отвечает за:

- список сообщений;
- текст ввода;
- suggested prompts;
- имитацию typing state;
- вызов `DemoChatService`;
- применение сценария к текущему trip;
- добавление assistant response.

## 8. Локальные сервисы

### 8.1. DemoTripService

Задачи:

- вернуть базовый Tokyo itinerary;
- при необходимости выбрать вариант на основе onboarding answers;
- хранить/поставлять демо-данные без сети.

### 8.2. DemoChatService

Задачи:

- принять текущий trip и пользовательский текст;
- распознать ключевые слова;
- выбрать подходящий `ChatDemoScenario`;
- вернуть:
  - assistant message;
  - updated trip;
  - короткое описание изменений.

Пример логики:

- contains "anime", "gaming", "manga" -> anime scenario;
- contains "cheap", "budget", "cheaper" -> budget scenario;
- contains "food", "ramen", "sushi" -> food scenario;
- contains "less walking", "relax", "tired" -> relaxed scenario;
- contains "night", "view", "skyline" -> night views scenario.

### 8.3. RouteBuilder

Задачи:

- строить `MKPolyline` из координат мест;
- рассчитывать bounding region для выбранного дня;
- подготавливать данные для MapKit.

На первом этапе можно рисовать прямую polyline между точками. Если понадобится более реалистичная геометрия, можно позже использовать `MKDirections`, но для стабильного демо лучше оставить локальные линии.

## 9. MapKit реализация

### 9.1. Карта

Нужно реализовать `TripMapView` на SwiftUI Map:

- центр на Токио;
- annotations для мест;
- выделение выбранного места;
- route polyline;
- автоматическое изменение camera/region при смене дня;
- плавная анимация при изменении маршрута.

### 9.2. Пины

Пины должны быть кастомными:

- номер места в маршруте;
- цвет дня/категории;
- визуальное выделение выбранного места.

### 9.3. Линия маршрута

Для презентации достаточно:

- соединить места текущего дня линией;
- обновлять линию при смене дня;
- обновлять линию после chat refinement.

## 10. Дизайн и UI направление

Дизайн будет прорабатываться позже, но уже на этапе архитектуры нужно оставить место для красивой визуальной системы.

### 10.1. Первичное направление

- современный travel/AI стиль;
- темный или semi-dark hero screen;
- яркие акценты: cyan, purple, blue;
- карточки с glassmorphism / blur эффектом;
- плавные анимации;
- крупная карта как главный visual element;
- bottom cards поверх карты.

### 10.2. Компоненты

Нужно заранее выделить:

- `PrimaryButton`;
- `CardContainer`;
- `TagView`;
- `ProgressDotsView`;
- `ChatBubbleView`;
- `PlaceCardView`;
- `DaySelectorView`.

Это позволит позже быстро улучшить дизайн без переписывания логики.

## 11. План реализации по этапам

### Этап 1. Подготовить основу проекта

- Убрать default `Hello, world!`.
- Создать базовую структуру папок.
- Добавить `AppRouter`.
- Добавить root container с `NavigationStack`.
- Подключить router через `environmentObject`.
- Проверить, что приложение запускается.

### Этап 2. Создать модели

- Добавить `Trip`.
- Добавить `TripDay`.
- Добавить `Place`.
- Добавить `ChatMessage`.
- Добавить onboarding-related models.
- Добавить enums для категорий, интересов и travel style.
- Проверить, что модели удобны для SwiftUI preview и hardcoded data.

### Этап 3. Создать hardcoded Tokyo data

- Добавить базовый маршрут `Classic Tokyo`.
- Добавить минимум 2-3 дня маршрута.
- Для каждого места указать:
  - name;
  - description;
  - coordinate;
  - time;
  - category;
  - cost;
  - duration;
  - tags;
  - reason to visit.
- Добавить альтернативные сценарии:
  - anime/gaming;
  - cheaper route;
  - food route;
  - relaxed/less walking;
  - night views.

### Этап 4. Welcome screen

- Сделать стартовый экран.
- Добавить название и tagline.
- Добавить кнопку `Start planning`.
- Подключить переход в onboarding.
- Подготовить место для будущих visual effects.

### Этап 5. Onboarding wizard

- Реализовать `OnboardingViewModel`.
- Сделать 6 шагов:
  - destination;
  - dates/duration;
  - companions;
  - interests;
  - style;
  - wishes.
- Добавить progress indicator.
- Добавить кнопки next/back.
- Сохранять ответы.
- После последнего шага переходить на generation screen.

### Этап 6. Loading / generation screen

- Реализовать `LoadingViewModel`.
- Показать staged generation.
- Имитировать AI generation с задержками.
- Создать trip через `DemoTripService`.
- После завершения перейти на основной экран.

### Этап 7. Главный экран маршрута

- Реализовать `TripViewModel`.
- Реализовать layout:
  - карта сверху/на весь экран;
  - overlay summary;
  - day selector;
  - horizontal list of place cards;
  - chat button.
- Добавить переключение дней.
- Добавить выбор места.
- Обновлять UI при выборе места.

### Этап 8. MapKit

- Реализовать `TripMapView`.
- Показать карту Токио.
- Добавить annotations.
- Добавить route polyline.
- Добавить camera update при смене дня.
- Добавить selected pin state.
- Проверить, что карта красиво выглядит на симуляторе.

### Этап 9. Place details

- Сделать bottom sheet или detail screen.
- Показывать информацию о месте.
- Добавить описание на английском.
- Добавить budget/time/category.
- Добавить reason-to-visit текст, чтобы поддержать AI-personalization narrative.

### Этап 10. Chat screen

- Реализовать `ChatViewModel`.
- Реализовать `ChatView`.
- Добавить список сообщений.
- Добавить input field.
- Добавить suggested prompts для презентации.
- Добавить typing indicator.
- При отправке сообщения вызывать `DemoChatService`.
- После ответа обновлять trip.
- Возвращаться на карту с обновленным маршрутом или обновлять маршрут на фоне.

### Этап 11. Chat demo scenarios

- Реализовать сценарий "anime and gaming".
- Реализовать сценарий "cheaper".
- Реализовать сценарий "more food".
- Реализовать сценарий "less walking".
- Реализовать сценарий "night views".
- Для каждого сценария подготовить:
  - user prompt;
  - assistant response;
  - updated trip;
  - changed summary;
  - визуально заметные изменения на карте.

### Этап 12. Презентационный polish

- Добавить плавные анимации переходов.
- Улучшить карточки.
- Добавить красивые цвета.
- Добавить microcopy на английском.
- Добавить empty/error states только если они нужны.
- Проверить весь scripted demo flow.

### Этап 13. Финальная проверка перед презентацией

- Проверить запуск на нужном симуляторе/устройстве.
- Пройти полный сценарий от welcome до chat update.
- Проверить, что нет зависаний.
- Проверить, что route update заметен.
- Проверить, что MapKit не требует дополнительных permissions.
- Проверить английские тексты.
- Подготовить список фраз, которые нужно вводить в чат на презентации.

## 12. Приоритеты для первой рабочей версии

Минимальная версия должна включать:

1. Welcome screen.
2. Onboarding wizard.
3. Loading screen.
4. Hardcoded Tokyo itinerary.
5. Map with pins.
6. Day selector.
7. Place cards.
8. Chat screen.
9. Минимум 3 chat scenarios, которые реально меняют маршрут.

Если времени будет мало, можно временно упростить:

- не делать отдельный details screen;
- оставить только 1-2 дня маршрута;
- использовать прямые линии между точками;
- сделать простую визуальную систему без сложных эффектов;
- оставить только suggested prompts вместо свободного ввода.

## 13. Риски и решения

### 13.1. Риск: MapKit route rendering займет много времени

Решение: рисовать простую polyline по координатам мест, без `MKDirections`.

### 13.2. Риск: чат будет выглядеть ненастоящим

Решение: добавить typing indicator, задержку ответа, confident assistant copy и заметное изменение маршрута.

### 13.3. Риск: onboarding не влияет на результат

Решение: на первом этапе это допустимо, но тексты loading screen и trip summary должны создавать ощущение персонализации. Позже можно добавить легкое ветвление по выбранным interests.

### 13.4. Риск: дизайн придется сильно менять

Решение: заранее вынести основные UI-компоненты и DesignSystem, чтобы можно было быстро заменить визуальный стиль.

### 13.5. Риск: презентационный сценарий сломается

Решение: использовать только локальные данные, suggested prompts и заранее проверенный flow.

## 14. Предлагаемый демо-сценарий для презентации

1. Открыть приложение.
2. Показать welcome screen и объяснить идею:
   - "Trai replaces hours of manual trip planning with one short conversation."
3. Пройти onboarding:
   - Tokyo;
   - 3 days;
   - friends;
   - food, culture, night views;
   - balanced;
   - "We want local food and beautiful photo spots."
4. Показать loading screen:
   - "The app is generating a personalized itinerary."
5. Показать карту:
   - pins;
   - route;
   - day cards;
   - estimated budget.
6. Открыть place card:
   - показать описание и reason to visit.
7. Открыть чат.
8. Ввести:
   - "Make it more focused on anime and gaming."
9. Показать assistant response.
10. Вернуться на карту и показать, что маршрут изменился:
    - Akihabara;
    - Ikebukuro;
    - Nakano Broadway.
11. Ввести второй запрос:
    - "Make the trip cheaper."
12. Показать, что бюджет снизился и маршрут стал более budget-friendly.

## 15. Что нужно уточнить перед реализацией

- Нужна ли поддержка только iPhone или еще iPad?
- Какая минимальная версия iOS?
- Сколько дней маршрута точно показываем: 1, 2 или 3?
- Нужен ли весь текст интерфейса на английском для презентации?
- Нужно ли сохранять состояние между запусками приложения?
- Какие именно чат-команды будут использоваться во время выступления?
- Хотим ли мы показывать приложение как полностью готовый продукт или как prototype/demo?
- Нужны ли реальные фотографии мест или достаточно стильных карточек и карты?
- Нужно ли добавлять экран "Possible improvements" внутри приложения или это останется только в презентации?

## 16. Рекомендуемый порядок после согласования плана

После того как план будет скорректирован, лучше выполнять разработку в таком порядке:

1. Скелет архитектуры и router.
2. Модели и hardcoded Tokyo data.
3. Welcome + onboarding + loading.
4. Trip screen без сложного дизайна.
5. MapKit pins и route.
6. Chat scenarios.
7. Полировка presentation flow.
8. Финальный дизайн.

Такой порядок позволит быстро получить рабочую версию, а затем улучшать визуальную часть без риска сломать основную логику.
