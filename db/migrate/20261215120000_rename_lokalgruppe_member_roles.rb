# frozen_string_literal: true

#  Copyright (c) 2012-2026, Zentralverband Schweizer Volkstheater. This file is part of
#  hitobito_zsv and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_zsv.

class RenameLokalgruppeMemberRoles < ActiveRecord::Migration[8.1]
  PREFIX = "Group::LokalgruppeMitglieder::"

  RENAMES = {
    "Aktivmitglied" => "Einzelmitglied",
    "Veteran" => "Ehrenmitglied",
    "Goenner" => "Freimitglied"
  }.freeze

  def up
    RENAMES.each { |from, to| rename_role_type(from, to) }
  end

  def down
    RENAMES.each { |from, to| rename_role_type(to, from) }
  end

  private

  def rename_role_type(from, to)
    execute <<~SQL.squish
      UPDATE roles
      SET type = #{quote("#{PREFIX}#{to}")}
      WHERE type = #{quote("#{PREFIX}#{from}")}
    SQL
  end

  def quote(value)
    connection.quote(value)
  end
end
