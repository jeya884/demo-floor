// ============================================
// PAPERFLOOR - DATABASE FUNCTIONS
// ============================================

async function getCompaniesFromSupabase() {

  if (!window.supabaseClient) {
    return [];
  }

  const { data, error } =
    await window.supabaseClient
      .from("companies")
      .select("*")
      .eq("active", true)
      .order("symbol");

  if (error) {
    console.error("Company database error:", error);
    throw error;
  }

  return data || [];
}


// --------------------------------------------
// Find student
// --------------------------------------------

async function getStudentFromSupabase(rollNumber) {

  if (!window.supabaseClient) {
    return null;
  }

  const { data, error } =
    await window.supabaseClient
      .from("students")
      .select("*")
      .eq("roll_number", rollNumber)
      .maybeSingle();

  if (error) {
    console.error("Student database error:", error);
    throw error;
  }

  return data;
}


// --------------------------------------------
// Student orders
// --------------------------------------------

async function getOrdersFromSupabase(studentId) {

  if (!window.supabaseClient) {
    return [];
  }

  const { data, error } =
    await window.supabaseClient
      .from("orders")
      .select("*")
      .eq("student_id", studentId)
      .order("ordered_at", {
        ascending: false
      });

  if (error) {
    console.error("Orders database error:", error);
    throw error;
  }

  return data || [];
}


// --------------------------------------------
// Trade history
// --------------------------------------------

async function getTradeHistoryFromSupabase(studentId) {

  if (!window.supabaseClient) {
    return [];
  }

  const { data, error } =
    await window.supabaseClient
      .from("trade_history")
      .select("*")
      .eq("student_id", studentId)
      .order("trade_date", {
        ascending: false
      });

  if (error) {
    console.error(
      "Trade history database error:",
      error
    );

    throw error;
  }

  return data || [];
}


// --------------------------------------------
// Portfolio
// --------------------------------------------

async function getPortfolioFromSupabase(studentId) {

  if (!window.supabaseClient) {
    return null;
  }

  const { data, error } =
    await window.supabaseClient
      .from("student_portfolios")
      .select("*")
      .eq("student_id", studentId)
      .maybeSingle();

  if (error) {
    console.error(
      "Portfolio database error:",
      error
    );

    throw error;
  }

  return data;
}


// --------------------------------------------
// Save order
// --------------------------------------------

async function saveOrderToSupabase(order) {

  if (!window.supabaseClient) {
    throw new Error(
      "Supabase is not connected."
    );
  }

  const { data, error } =
    await window.supabaseClient
      .from("orders")
      .insert(order)
      .select()
      .single();

  if (error) {
    console.error(
      "Save order error:",
      error
    );

    throw error;
  }

  return data;
}


// --------------------------------------------
// Save trade history
// --------------------------------------------

async function saveTradeHistoryToSupabase(trade) {

  if (!window.supabaseClient) {
    throw new Error(
      "Supabase is not connected."
    );
  }

  const { data, error } =
    await window.supabaseClient
      .from("trade_history")
      .insert(trade)
      .select()
      .single();

  if (error) {
    console.error(
      "Save trade history error:",
      error
    );

    throw error;
  }

  return data;
}


// --------------------------------------------
// Database connection test
// --------------------------------------------

async function testSupabaseConnection() {

  if (!window.supabaseClient) {
    return {
      online: false,
      message: "Supabase client not configured."
    };
  }

  try {

    const { error } =
      await window.supabaseClient
        .from("companies")
        .select("id")
        .limit(1);

    if (error) {
      throw error;
    }

    return {
      online: true,
      message: "Supabase database connected."
    };

  } catch (error) {

    return {
      online: false,
      message: error.message
    };
  }
}
