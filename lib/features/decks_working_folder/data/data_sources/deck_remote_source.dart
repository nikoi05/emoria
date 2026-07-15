import 'package:emoria_anki_like/core/error/exceptions.dart';
import 'package:emoria_anki_like/features/decks_working_folder/data/model/deck_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class DeckRemoteSource {
Future<List<DeckModel>> getDecks({ required String? parentDeckID});
Future<DeckModel> getDeckById({required String id});
Future<DeckModel> createDeck({
required DeckModel deckModel});
Future<DeckModel> updateDeck({ required DeckModel deckModel});
Future<void> deleteDeck({required String id});
}




// implementation

 class DeckRemoteImp implements DeckRemoteSource {
 final SupabaseClient supabaseCliente;
  DeckRemoteImp(this.supabaseCliente);
  
  static const _table = 'tbl_decks';
  @override
  Future<DeckModel> getDeckById({required String id})  async{
  try{
    final row = await supabaseCliente.from(_table).select().eq('id', id).single();
    return DeckModel.fromJson(row);
  }on PostgrestException catch (e) {
    if(e.code == 'PGRST116'){
      throw DeckException('Deck not found');
    }
    throw DeckException(e.message);
  }
  }
  
  @override
  Future<List<DeckModel>> getDecks({required String? parentDeckID}) async {
    try {
      final query = supabaseCliente.from(_table).select();
      final filtered = parentDeckID == null
          ? query.filter('parent_deck_id', 'is', null)
          : query.eq('parent_deck_id', parentDeckID);
      final rows = await filtered
          .eq('is_archived', false)
          .order('created_at', ascending: false);

      return rows.map((row) => DeckModel.fromJson(row)).toList();
    } on PostgrestException catch (e) {
      throw DeckException(e.message);
    }
  }
  
  @override
  Future<DeckModel> createDeck({required DeckModel deckModel}) async {
    try{
      final row = await supabaseCliente.from(_table).insert(deckModel.toJson()).select().single();
      return DeckModel.fromJson(row);
    }on PostgrestException catch(e){
      throw DeckException(e.message);
    }
  }
  
  @override
  Future<void> deleteDeck({required String id}) async {
    try {
      await supabaseCliente.from(_table).delete().eq('id', id);
    } on PostgrestException catch (e) {
      throw DeckException(e.message);
    }
  }

  @override
  Future<DeckModel> updateDeck({required DeckModel deckModel}) async {
    try {
      final row = await supabaseCliente
          .from(_table)
          .update(deckModel.toJson())
          .eq('id', deckModel.id)
          .select()
          .single();
      return DeckModel.fromJson(row);
    } on PostgrestException catch (e) {
      if (e.code == 'PGRST116') {
        throw DeckException('Deck not found');
      }
      throw DeckException(e.message);
    }
  }
}