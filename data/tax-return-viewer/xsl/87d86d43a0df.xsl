<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:exsl="http://exslt.org/common" exclude-result-prefixes="ihtkk exsl xsl xsi ixc" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" xmlns:ixc="urn:itax-web:compat">
  <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzẩảàèìòùáéíóúýâêîỉôûãñõäëïöüÿåæœçđøẵặằắậầấụờớợựừứệềếễọộồốịỳủơổỗ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZẨẢÀÈÌÒÙÁÉÍÓÚÝÂÊÎỈÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẴẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔỖ'"/><xsl:template name="tbaoHeader_01_TT89">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<xsl:param name="moTaBieuMau"/>
	<xsl:param name="loaiTokhai"/>
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			<tr>
				<td colspan="2" align="right">
					<div/>
					<div class="bieu_mau_div" style="width: 30%; float: right;">
						<div>Mẫu số: <b>
								<xsl:value-of select="$mauTBao"/>
							</b>
							 <br/>
                        <span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau"/>
                           ) </span>
                            
						</div>
						<br/>
					</div>	
				</td>
			</tr>
			<tr>
				<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						BỘ TÀI CHÍNH <br/>
						<b>CỤC THUẾ </b><br/>
						 _______________<br/></div>
						 <div class="align-c">Số: <xsl:value-of select="$soTBao"/>/TB-TĐT
					</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập - Tự do - Hạnh phúc</b><br/>
					_______________<br/>
					<i>Hà Nội, ngày <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'yyyy')"/></i>
					</div>
				</td>
			</tr>
			<tr>
				<td colspan="2" align="center">
					<br/><br/><br/>
					<b>THÔNG BÁO</b><br/>
				<xsl:if test="TBaoThueDTu/TBaoThue/NDungTBao/trangThai='Y'"><b>Về việc tiếp nhận <xsl:value-of select="$loaiTokhai"/></b>
						</xsl:if>
				<xsl:if test="TBaoThueDTu/TBaoThue/NDungTBao/trangThai='N'"><b>Về việc không tiếp nhận <xsl:value-of select="$loaiTokhai"/></b>
						</xsl:if>
				</td>
			</tr>
		</tbody>
	</table>
</xsl:template>
  
  
  <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes"/>
  <xsl:template match="/">
    <xsl:variable name="viewXml">
      <xsl:apply-templates select="node()" mode="viewXml"/>
    </xsl:variable>
    <xsl:for-each select="exsl:node-set($viewXml)">
      <xsl:call-template name="hoanThue"/>
    </xsl:for-each>
  </xsl:template>
  <xsl:template match="*" mode="viewXml">
    <xsl:choose>
      <xsl:when test="namespace-uri() = '' or namespace-uri() = 'http://kekhaithue.gdt.gov.vn/TBaoThue'">
        <xsl:element name="{local-name()}">
          <xsl:copy-of select="@*"/>
          <xsl:apply-templates select="node()" mode="viewXml"/>
        </xsl:element>
      </xsl:when>
      <xsl:otherwise>
        <xsl:copy>
          <xsl:copy-of select="@*"/>
          <xsl:apply-templates select="node()" mode="viewXml"/>
        </xsl:copy>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  <xsl:template match="text()" mode="viewXml">
    <xsl:value-of select="."/>
  </xsl:template>
  <xsl:template name="hoanThue">
    <xsl:variable name="chung" select="TBaoThueDTu/TBaoThue/TTinChung"/>
    <xsl:variable name="nd" select="TBaoThueDTu/TBaoThue/NDungTBao"/>
    <xsl:variable name="tenNNhan">
      <xsl:if test="$nd/loaiNNT='CN'">Ông/Bà </xsl:if>
      <xsl:value-of select="$chung/NNhanTBaoThue/tenNNhan"/>
    </xsl:variable>
    <xsl:variable name="nguoiGui">
      <xsl:value-of select="$tenNNhan"/>
      <xsl:if test="normalize-space($chung/DaiLyThue/tenDLT) != ''"> do <xsl:value-of select="$chung/DaiLyThue/tenDLT"/>, mã số thuế <xsl:value-of select="$chung/DaiLyThue/maDLT"/> đại diện</xsl:if>
    </xsl:variable>
    <div class="tbao-hoan-thue">
      <style type="text/css">
		.tbao-hoan-thue { padding: 0; font-family: "Times New Roman", serif; font-size: 12pt; line-height: 1.15; word-spacing: normal; letter-spacing: normal; color: #000; }
		.tbao-hoan-thue .hoan-thue-paragraph { margin: 0; text-align: left; text-indent: 1cm; }
		.tbao-hoan-thue .hoan-thue-paragraph .hoan-thue-paragraph { margin-top: 0; margin-bottom: 0; }
		.tbao-hoan-thue .hoan-thue-section { margin: 6pt 0 3pt; text-align: left; text-indent: 0; page-break-after: avoid; }
		.tbao-hoan-thue table.tkhai_table { width: 100%; margin: 3pt 0 6pt; table-layout: fixed; border-collapse: collapse; line-height: 1.15; }
		.tbao-hoan-thue table.tkhai_table td { padding: 3pt 5pt; vertical-align: top; text-align: left; text-indent: 0; word-wrap: break-word; }
		.tbao-hoan-thue .hoan-thue-info td { width: 25%; }
		.tbao-hoan-thue .align-c { text-indent: 0; }
		.tbao-hoan-thue #sigDiv { margin-top: 10pt; text-indent: 0; }
		</style>
      <xsl:call-template name="tbaoHeader_01_TT89">
        <xsl:with-param name="mauTBao" select="'01/TB-TĐT'"/>
        <xsl:with-param name="soTBao" select="$chung/TTinTBaoThue/soTBao"/>
        <xsl:with-param name="ngayTBao" select="$chung/TTinTBaoThue/ngayTBao"/>
        <xsl:with-param name="moTaBieuMau" select="'Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
        <xsl:with-param name="loaiTokhai" select="'hồ sơ'"/>
      </xsl:call-template>
      <xsl:if test="$nd/trangThai='F'">
        <div class="align-c">
          <b>Về việc tiếp nhận hồ sơ khai thuế, không tiếp nhận hồ sơ hoàn thuế</b>
        </div>
      </xsl:if>
      <div class="hoan-thue-paragraph">Căn cứ quy định tại Luật Quản lý thuế ngày 10/12/2025;</div>
      <div class="hoan-thue-paragraph">Căn cứ quy định tại Thông tư số 89/2026/TT-BTC ngày 30/6/2026 của Bộ trưởng Bộ Tài chính;</div>
      <div class="hoan-thue-paragraph">Căn cứ hồ sơ của <xsl:value-of select="$nguoiGui"/> gửi đến <xsl:value-of select="$chung/CQT/tenCQT"/> đã được Hệ thống thông tin giải quyết thủ tục hành chính ghi nhận.</div>
      <div class="hoan-thue-paragraph">Cơ quan thuế thông báo kết quả xử lý hồ sơ điện tử như sau:</div>
      <div class="hoan-thue-section">
        <b>1. Thông tin hồ sơ, chứng từ điện tử</b>
      </div>
      <xsl:choose>
        <xsl:when test="$nd/trangThai='Y'">
          <xsl:for-each select="$nd/HoSoThue/CTietHoSoThue">
            <table class="tkhai_table hoan-thue-info" width="100%">
              <tr>
                <td>
                  <b>Tên hồ sơ</b>
                </td>
                <td>
                  <xsl:value-of select="tenHoSo_ChungTu"/>
                </td>
                <td>
                  <b>Mẫu số</b>
                </td>
                <td>
                  <xsl:value-of select="mauSo"/>
                </td>
              </tr>

              <tr>
                <td>
                  <b>
					  <xsl:choose>
						<xsl:when test="loaiHoSo_ChungTu='C'">Lần nộp</xsl:when>
						<xsl:when test="loaiHoSo_ChungTu='B'">Lần bổ sung thứ</xsl:when>
					  </xsl:choose>
					</b>
                </td>
                <td>
                  <xsl:value-of select="lanNop"/>
                </td>
                <td>
                  <b>Kỳ tính thuế</b>
                </td>
                <td>
                  <xsl:value-of select="kyTinhThue"/>
                </td>
              </tr>
              <tr>
                <td>
                  <b>Loại hồ sơ/chứng từ</b>
                </td>
                <td>
                  <xsl:choose>
                    <xsl:when test="loaiHoSo_ChungTu='C'">Chính thức</xsl:when>
                    <xsl:when test="loaiHoSo_ChungTu='B'">Bổ sung</xsl:when>
                    <xsl:otherwise>
                      <xsl:value-of select="loaiHoSo_ChungTu"/>
                    </xsl:otherwise>
                  </xsl:choose>
                </td>
                <td>
                  <b>Kỳ hoàn/miễn/giảm thuế</b>
                </td>
                <td>
                  Từ kỳ <xsl:value-of select="kyHoanTu"/> đến kỳ <xsl:value-of select="kyHoanDen"/>
                </td>
              </tr>
              <tr>
                <td>
                  <b>Thời điểm ghi nhận</b>
                </td>
                <td>
                  <xsl:if test="normalize-space($nd/ngayNopThucTe) != ''">
                    <xsl:value-of select="ihtkk:stringDatetime($nd/ngayNopThucTe,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetime($nd/ngayNopThucTe,'mi')"/> phút, <xsl:call-template name="ngayHoanThue"><xsl:with-param name="ngay" select="$nd/ngayNopThucTe"/></xsl:call-template></xsl:if>
                </td>
                <td>
                  <b>Mã hồ sơ TTHC</b>
                </td>
                <td>
                  <xsl:value-of select="ma_HoSo"/>
                </td>
              </tr>
              <tr>
                <td>
                  <b>Mã giao dịch điện tử</b>
                </td>
                <td>
                  <xsl:value-of select="maGiaoDichDTu"/>
                </td>
                <td>
                  <b>Hồ sơ khai thuế đồng thời là hồ sơ hoàn/miễn/giảm thuế</b>
                </td>
                <td>
                  <input type="checkbox" disabled="disabled">
                    <xsl:if test="hoSo_Hoan_mien_giam='true' or hoSo_Hoan_mien_giam='1'">
                      <xsl:attribute name="checked">checked</xsl:attribute>
                    </xsl:if>
                  </input>
                </td>
              </tr>
            </table>
          </xsl:for-each>
          <div class="hoan-thue-section">
            <b>2. Kết quả xử lý</b>
          </div>
          <div class="hoan-thue-paragraph">- Hồ sơ khai thuế của <xsl:value-of select="$nguoiGui"/> đã được cơ quan thuế tiếp nhận giải quyết.</div>
          <xsl:if test="normalize-space($nd/ngayTiepNhan) != ''">
            <div class="hoan-thue-paragraph">Ngày tiếp nhận giải quyết: <xsl:call-template name="ngayHoanThue"><xsl:with-param name="ngay" select="$nd/ngayTiepNhan"/></xsl:call-template></div>
          </xsl:if>
          <xsl:if test="normalize-space($nd/ngayHoanThanh) != ''">
            <div class="hoan-thue-paragraph">Ngày người nộp thuế hoàn thành thủ tục hành chính: <xsl:call-template name="ngayHoanThue"><xsl:with-param name="ngay" select="$nd/ngayHoanThanh"/></xsl:call-template></div>
          </xsl:if>
          <xsl:if test="normalize-space($nd/phanLoaiHoan) != ''">
			<div class="hoan-thue-paragraph">Hồ sơ hoàn thuế của người nộp thuế được phân loại như sau: <xsl:choose><xsl:when test="$nd/phanLoaiHoan='01'">Hoàn thuế trước</xsl:when><xsl:when test="$nd/phanLoaiHoan='02'">Kiểm tra trước</xsl:when><xsl:when test="$nd/phanLoaiHoan='03'">Hồ sơ hoàn trước và có một phần số tiền đề nghị hoàn thuế trong hồ sơ hoàn thuế có rủi ro cao</xsl:when><xsl:otherwise><xsl:value-of select="$nd/phanLoaiHoan"/></xsl:otherwise></xsl:choose></div>          
			  <xsl:if test="($nd/phanLoaiHoan='02' or $nd/phanLoaiHoan='03') and normalize-space($nd/lyDoPhanLoai) != ''">
				<div class="hoan-thue-paragraph">Lý do phân loại hồ sơ kiểm tra trước (nếu có): <xsl:value-of select="$nd/lyDoPhanLoai"/></div>
			  </xsl:if>
			  <div class="hoan-thue-paragraph">Thời gian hẹn trả kết quả giải quyết:
									<xsl:choose><xsl:when test="$nd/phanLoaiHoan='01'">Chậm nhất là 06 ngày làm việc kể từ ngày cơ quan thuế có thông báo tiếp nhận hồ sơ hoàn thuế.</xsl:when><xsl:when test="$nd/phanLoaiHoan='02'">Chậm nhất là 10 ngày làm việc kể từ ngày cơ quan thuế ban hành kết luận hoặc quyết định xử lý vi phạm sau khi kiểm tra tại trụ sở người nộp thuế.</xsl:when><xsl:when test="$nd/phanLoaiHoan='03'"><div class="hoan-thue-paragraph">Chậm nhất là 06 ngày làm việc kể từ ngày cơ quan thuế có thông báo tiếp nhận hồ sơ hoàn thuế đối với số tiền hoàn thuế trước là <xsl:call-template name="hoanThueSoTien"><xsl:with-param name="giaTri" select="$nd/soTienHoanTruoc"/></xsl:call-template> đồng.</div><div class="hoan-thue-paragraph">Chậm nhất là 10 ngày làm việc kể từ ngày cơ quan thuế có thông báo tiếp nhận hồ sơ hoàn thuế đối với số tiền kiểm tra trước là <xsl:call-template name="hoanThueSoTien"><xsl:with-param name="giaTri" select="$nd/soTienKiemTruoc"/></xsl:call-template> đồng.</div></xsl:when></xsl:choose>
			  </div>
		  </xsl:if>
		<xsl:if test="normalize-space($nd/soTienHoanTruoc) != '' and normalize-space($nd/soTienKiemTruoc) != ''">
          <div class="hoan-thue-paragraph">Trường hợp hồ sơ cần giải trình, bổ sung thông tin, tài liệu, cơ quan thuế sẽ có thông báo gửi người nộp thuế.</div>
          <div class="hoan-thue-paragraph">Kết quả giải quyết hồ sơ được trả qua hệ thống thông tin giải quyết thủ tục hành chính.</div>
		</xsl:if>
        </xsl:when>
        <xsl:when test="$nd/trangThai='N'">
          <xsl:for-each select="$nd/HoSoThue/CTietHoSoThue">
            <table class="tkhai_table hoan-thue-info" width="100%">
              <tr>
                <td>
                  <b>Tên hồ sơ</b>
                </td>
                <td>
                  <xsl:value-of select="tenHoSo_ChungTu"/>
                </td>
                <td>
                  <b>Mẫu số</b>
                </td>
                <td>
                  <xsl:value-of select="mauSo"/>
                </td>
              </tr>
              <tr>
                <td>
                  <b>Loại hồ sơ/chứng từ</b>
                </td>
                <td>Tờ khai</td>
                <td>
                  <b>Kỳ tính thuế</b>
                </td>
                <td>
                  <xsl:value-of select="kyTinhThue"/>
                </td>
              </tr>
              <tr>
                <td>              
                  <b>
					  <xsl:choose>
						<xsl:when test="loaiHoSo_ChungTu='C'">Lần nộp</xsl:when>
						<xsl:when test="loaiHoSo_ChungTu='B'">Lần bổ sung thứ</xsl:when>
					  </xsl:choose>
					</b>             
                </td>
                <td>           
                  <xsl:value-of select="lanNop"/>
                </td>
                <td>
                  <b>Kỳ hoàn/miễn/giảm thuế</b>
                </td>
                <td>
                  <xsl:value-of select="kyHoan_Mien_Giam"/>
                </td>
              </tr>
              <tr>
                <td>
                  <b>Thời điểm ghi nhận</b>
                </td>
                <td>
                  <xsl:if test="normalize-space($nd/ngayNopThucTe) != ''">
                    <xsl:value-of select="ihtkk:stringDatetime($nd/ngayNopThucTe,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetime($nd/ngayNopThucTe,'mi')"/> phút, <xsl:call-template name="ngayHoanThue"><xsl:with-param name="ngay" select="$nd/ngayNopThucTe"/></xsl:call-template></xsl:if></td>
                <td>
                  <b>Mã hồ sơ TTHC</b>
                </td>
                <td>
                  <xsl:value-of select="ma_HoSo"/>
                </td>
              </tr>
              <tr>
                <td>
                  <b>Mã giao dịch điện tử</b>
                </td>
                <td>
                  <xsl:value-of select="maGiaoDichDTu"/>
                </td>
                <td>
                  <b>Hồ sơ khai thuế đồng thời là hồ sơ hoàn/miễn/giảm thuế</b>
                </td>
                <td>
                  <input type="checkbox" disabled="disabled">
                    <xsl:if test="hoSo_Hoan_mien_giam='true' or hoSo_Hoan_mien_giam='1'">
                      <xsl:attribute name="checked">checked</xsl:attribute>
                    </xsl:if>
                  </input>
                </td>
              </tr>
            </table>
          </xsl:for-each>
          <div class="hoan-thue-section">
            <b>2. Kết quả xử lý</b>
          </div>
          <div class="hoan-thue-paragraph">- Cơ quan thuế không tiếp nhận hồ sơ khai thuế và hoàn thuế của <xsl:value-of select="$tenNNhan"/>, cụ thể như sau:</div>
          <xsl:variable name="loiHoan" select="$nd/LyDo/CTietLyDo[contains(mauSo, '01-8/GTGT') or contains(ttinLoiTrenTKhai, '01-8/GTGT') or contains(tenHoSo_ChungTu, 'Phụ lục') or contains(tenHoSo_ChungTu, 'phụ lục')]"/>
          <xsl:if test="$nd/LyDo/CTietLyDo[normalize-space(mauSo) != '']">
            <table class="tkhai_table" width="100%">
              <tr>
                <td style="width:6%">
                  <b>STT</b>
                </td>
                <td style="width:20%">
                  <b>Tên hồ sơ/chứng từ</b>
                </td>
                <td style="width:18%">
                  <b>Mẫu số</b>
                </td>
                <td style="width:24%">
                  <b>Thông tin có sai sót/Lý do không tiếp nhận</b>
                </td>
                <td style="width:20%">
                  <b>Hướng dẫn xử lý</b>
                </td>
                <td style="width:12%">
                  <b>Ghi chú</b>
                </td>
              </tr>
              <xsl:for-each select="$nd/LyDo/CTietLyDo[normalize-space(mauSo) != '']">
                <tr>
                  <td class="align-c">
                    <xsl:value-of select="position()"/>
                  </td>
                  <td>
                    <xsl:value-of select="tenHS_ChungTu"/>
                  </td>
                  <td>
                    <xsl:value-of select="mauSo"/>
                  </td>
                  <td>
                    - <xsl:value-of select="tenNhomLoi"/>
                    <xsl:if test="normalize-space(tenLoi) != ''"> (<xsl:value-of select="tenLoi"/>)</xsl:if><br/>
                    <xsl:if test="normalize-space(ttinLoiTrenTKhai) != ''"> - <xsl:value-of select="ttinLoiTrenTKhai"/></xsl:if>
				  </td>
                  <td>
                    <xsl:value-of select="huongDanXuLy"/>
                  </td>
                  <td/>
                </tr>
              </xsl:for-each>
            </table>
          </xsl:if>
          <div class="hoan-thue-paragraph">Đề nghị <xsl:value-of select="$tenNNhan"/> điều chỉnh hồ sơ khai thuế và phụ lục đề nghị hoàn thuế GTGT (nếu có nhu cầu đề nghị hoàn thuế).</div>
        </xsl:when>
        <xsl:when test="$nd/trangThai='F'">
          <xsl:for-each select="$nd/HoSoThue/CTietHoSoThue">
            <table class="tkhai_table hoan-thue-info" width="100%">
              <tr>
                <td>
                  <b>Tên hồ sơ</b>
                </td>
                <td>
                  <xsl:value-of select="tenHoSo_ChungTu"/>
                </td>
                <td>
                  <b>Mẫu số</b>
                </td>
                <td>
                  <xsl:value-of select="mauSo"/>
                </td>
              </tr>
              <tr>
                <td>
                  <b>Loại hồ sơ/chứng từ</b>
                </td>
                <td>Tờ khai</td>
                <td>
                  <b>Kỳ tính thuế</b>
                </td>
                <td>
                  <xsl:value-of select="kyTinhThue"/>
                </td>
              </tr>
				<tr>
				  <td>
					<b>
					  <xsl:choose>
						<xsl:when test="loaiHoSo_ChungTu='C'">Lần nộp</xsl:when>
						<xsl:when test="loaiHoSo_ChungTu='B'">Lần bổ sung thứ</xsl:when>
					  </xsl:choose>
					</b>
				  </td>
				  <td>
					<xsl:value-of select="lanNop"/>
				  </td>
				  <td>
					<b>Kỳ hoàn/miễn/giảm thuế</b>
				  </td>
				  <td>
					<xsl:value-of select="kyHoan_Mien_Giam"/>
				  </td>
				</tr>
            </table>
            <table class="tkhai_table hoan-thue-info" width="100%">
              <tr>
                <td>
                  <b>Thời điểm ghi nhận</b>
                </td>
                <td>
                  <xsl:if test="normalize-space($nd/ngayNopThucTe) != ''">
                    <xsl:value-of select="ihtkk:stringDatetime($nd/ngayNopThucTe,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetime($nd/ngayNopThucTe,'mi')"/> phút, <xsl:call-template name="ngayHoanThue"><xsl:with-param name="ngay" select="$nd/ngayNopThucTe"/></xsl:call-template></xsl:if></td>
                <td>
                  <b>Mã hồ sơ TTHC</b>
                </td>
                <td>
                  <xsl:value-of select="ma_HoSo"/>
                </td>
              </tr>
              <tr>
                <td>
                  <b>Mã giao dịch điện tử</b>
                </td>
                <td>
                  <xsl:value-of select="maGiaoDichDTu"/>
                </td>
                <td>
                  <b>Hồ sơ khai thuế đồng thời là hồ sơ hoàn/miễn/giảm thuế</b>
                </td>
                <td>
                  <input type="checkbox" disabled="disabled">
                    <xsl:if test="hoSo_Hoan_mien_giam='true' or hoSo_Hoan_mien_giam='1'">
                      <xsl:attribute name="checked">checked</xsl:attribute>
                    </xsl:if>
                  </input>
                </td>
              </tr>
            </table>
          </xsl:for-each>
          <div class="hoan-thue-section">
            <b>2. Kết quả xử lý</b>
          </div>
          <div class="hoan-thue-paragraph">- Hồ sơ khai thuế của <xsl:value-of select="$nguoiGui"/> đã được cơ quan thuế tiếp nhận giải quyết.</div>
          <xsl:if test="normalize-space($nd/ngayTiepNhan) != ''">
            <div class="hoan-thue-paragraph">Ngày tiếp nhận giải quyết: <xsl:call-template name="ngayHoanThue"><xsl:with-param name="ngay" select="$nd/ngayTiepNhan"/></xsl:call-template></div>
          </xsl:if>
          <xsl:if test="normalize-space($nd/ngayHoanThanh) != ''">
            <div class="hoan-thue-paragraph">Ngày người nộp thuế hoàn thành thủ tục hành chính: <xsl:call-template name="ngayHoanThue"><xsl:with-param name="ngay" select="$nd/ngayHoanThanh"/></xsl:call-template></div>
          </xsl:if>
          <div class="hoan-thue-paragraph">- Cơ quan thuế không tiếp nhận hồ sơ hoàn thuế của <xsl:value-of select="$tenNNhan"/>, cụ thể như sau:</div>
          <xsl:if test="$nd/LyDo/CTietLyDo[normalize-space(mauSo) != '']">
            <table class="tkhai_table" width="100%">
              <tr>
                <td style="width:6%">
                  <b>STT</b>
                </td>
                <td style="width:20%">
                  <b>Tên hồ sơ/chứng từ</b>
                </td>
                <td style="width:18%">
                  <b>Mẫu số</b>
                </td>
                <td style="width:24%">
                  <b>Thông tin có sai sót/Lý do không tiếp nhận</b>
                </td>
                <td style="width:20%">
                  <b>Hướng dẫn xử lý</b>
                </td>
                <td style="width:12%">
                  <b>Ghi chú</b>
                </td>
              </tr>
              <xsl:for-each select="$nd/LyDo/CTietLyDo[normalize-space(mauSo) != '']">
                <tr>
                  <td class="align-c">
                    <xsl:value-of select="position()"/>
                  </td>
                  <td>
                    <xsl:value-of select="tenHS_ChungTu"/>
                  </td>
                  <td>
                    <xsl:value-of select="mauSo"/>
                  </td>
                  <td>
                    - <xsl:value-of select="tenNhomLoi"/>
                    <xsl:if test="normalize-space(tenLoi) != ''"> (<xsl:value-of select="tenLoi"/>)</xsl:if><br/>
                    <xsl:if test="normalize-space(ttinLoiTrenTKhai) != ''"> - <xsl:value-of select="ttinLoiTrenTKhai"/></xsl:if>         
                  </td>
                  <td>
                    <xsl:value-of select="huongDanXuLy"/>
                  </td>
                  <td/>
                </tr>
              </xsl:for-each>
            </table>
          </xsl:if>
          <div class="hoan-thue-paragraph">Đề nghị <xsl:value-of select="$tenNNhan"/> điều chỉnh hồ sơ khai thuế và phụ lục đề nghị hoàn thuế GTGT (nếu có nhu cầu đề nghị hoàn thuế).</div>
        </xsl:when>
      </xsl:choose>
      <div class="hoan-thue-paragraph">Nếu có vướng mắc, đề nghị truy cập hệ thống thông tin giải quyết thủ tục hành chính hoặc liên hệ với <xsl:value-of select="$chung/CQT/tenCQT"/> để được hỗ trợ.</div>
      <div class="hoan-thue-paragraph">Cơ quan thuế thông báo để <xsl:value-of select="$tenNNhan"/> được biết và thực hiện./.</div>
      <table style="page-break-inside: avoid;">
        <tr>
          <td>
            <div id="sigDiv"/>
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <xsl:template name="ngayHoanThue">
    <xsl:param name="ngay"/>
    <xsl:if test="normalize-space($ngay) != ''">ngày <xsl:value-of select="ihtkk:stringDatetime($ngay,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ngay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ngay,'yyyy')"/></xsl:if>
  </xsl:template>
  <xsl:decimal-format name="hoanThueVND" decimal-separator="," grouping-separator="."/>
  <xsl:template name="hoanThueSoTien">
    <xsl:param name="giaTri"/>
    <xsl:variable name="soTien" select="normalize-space($giaTri)"/>
    <xsl:choose>
      <xsl:when test="$soTien != '' and number($soTien) = number($soTien)">
        <xsl:value-of select="ixc:format-number(number($soTien), '#.##0,##', 'hoanThueVND')"/>
      </xsl:when>
      <xsl:otherwise>
        <xsl:text>—</xsl:text>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
</xsl:stylesheet>