<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/>
 <xsl:template name="tkhaiFooter_01TK_VSP_TT89">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="40%"/>
				<td width="10%"/>
				<td width="50%" class="align-c">
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
			</tr>
			<tr>
				<td class="align-c">
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ<br/>LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td/>
				<td class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc<br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
				</td>
			</tr>
			<tr>
				<td>
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/><br/>
					Chứng chỉ nghiệp vụ chuyên môn về thuế số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td/>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<i>(Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td/>
				<td/>
				<td class="align-c"/>
			</tr>
			<tr>
				
				<td/>
				<td/>
				<td colspan="1" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 89/2026/TT-BTC ngày 30/06/2026 của Bộ Tài chính'"/>
	<xsl:call-template name="tkhaiHeader_01TK_VSP_TT89">
		<xsl:with-param name="mauTKhai" select="'01/TK-VSP'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Liên doanh Việt - Nga Vietsovpetro)'"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
            <div class="content">
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Chỉ tiêu</b></td>
						<td class="align-c"><b>Mã số</b></td>
						<td class="align-c"><b>Đơn vị</b></td>
						<td class="align-c"><b>Giá trị</b></td>
					</tr>
					<tr>
						   <td class="align-c"><b>(1)</b></td>
						   <td class="align-c"><b>(2)</b></td>
						   <td class="align-c"><b>(3)</b></td>
						   <td class="align-c"><b>(4)</b></td>
						   <td class="align-c"><b>(5)</b></td>						   
						 </tr>
					<tr>
						<td class="align-c">1</td>
						<td>Sản lượng dầu khí xuất bán</td>
						<td class="align-c">[19]</td>
						<td class="align-c"><xsl:value-of select="($tkchinh/CT19/ten_donvitinh)"/></td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT19/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c"><i>1.1</i></td>
						<td><i>Sản lượng dầu thô, khí thiên nhiên xuất bán quy đổi [20]=[19]x[21]</i></td>
						<td class="align-c"><i>[20]</i></td>
							<td class="align-c"><i><xsl:value-of select="($tkchinh/CT20/ten_donvitinh)"/></i></td>
					    <td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT20/giaTri)"/></i></td>
					</tr>
						<tr>
						<td class="align-c"><i>1.2</i></td>
						<td><i>Hệ số quy đổi</i></td>
						<td class="align-c"><i>[21]</i></td>
					    <td class="align-c"><i><xsl:value-of select="($tkchinh/CT21/ten_donvitinh)"/></i></td>
					    <td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT21/giaTri)"/></i></td>
					</tr>
					<tr>
						<td class="align-c">2</td>
						<td>Giá tính thuế</td>
						<td class="align-c">[22]</td>
						<td class="align-c"><xsl:value-of select="($tkchinh/CT22/ten_donvitinh)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT22/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c">3</td>
						<td>Doanh thu [23]=[19]x[22]</td>
						<td class="align-c">[23]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct23)"/></td>
					</tr>
					<tr>
						<td class="align-c">4</td>
						<td>Tỷ giá khai thuế quy đổi</td>
						<td class="align-c">[24]</td>
					    <td class="align-c">VND/USD</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct24)"/></td>
					</tr>
					<tr>
						<td class="align-c">5</td>
						<td>Tỷ lệ dầu để lại theo kế hoạch</td>
						<td class="align-c">[25]</td>
					    <td class="align-c">%</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct25)"/></td>
					</tr>
					<tr>
						<td class="align-c">6</td>
						<td>Tỷ lệ thanh toán bằng USD</td>
						<td class="align-c">[26]</td>
						<td class="align-c">%</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct26)"/></td>
					</tr>
					<tr>
						<td class="align-c">7</td>
						<td>Tỷ lệ thuế tài nguyên tạm tính</td>
						<td class="align-c">[27]</td>
						<td class="align-c">%</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct27)"/></td>
					</tr>
					<tr>
						<td class="align-c">8</td>
						<td>Tỷ lệ thuế đặc biệt/xuất khẩu tạm tính</td>
						<td class="align-c">[28]</td>
						<td class="align-c">%</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct28)"/></td>
					</tr>
					<tr>
						<td class="align-c">9</td>
						<td>Sản lượng dầu lãi tạm tính [29]= [19]x[27]-[19]x[25]</td>
						<td class="align-c">[29]</td>
						<td class="align-c">Thùng</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct29)"/></td>
					</tr>
					<tr>
						<td class="align-c">10</td>
						<td>Số tiền thuế tài nguyên tạm tính phải nộp [30]=[23]x[27]</td>
						<td class="align-c">[30]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct30)"/></td>
					</tr>
					<tr>
						<td class="align-c">11</td>
						<td>Số tiền thuế tài nguyên nộp thừa theo quyết toán kỳ trước chuyển sang</td>
						<td class="align-c">[31]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct31)"/></td>
					</tr>
					<tr>
						<td class="align-c">12</td>
						<td>Số thuế tài nguyên phải nộp sau khi bù trừ với số thuế nộp thừa theo quyết toán kỳ trước [32]=[30]-[31]</td>
						<td class="align-c">[32]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct32)"/></td>
					</tr>
					<tr>
						<td class="align-c"><i>12.1</i></td>
						<td><i>Số thuế tài nguyên phải nộp bằng USD đối với thanh toán bằng USD [33]=[32]x[26]</i></td>
						<td class="align-c"><i>[33]</i></td>
						<td class="align-c"><i>USD</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct33)"/></i></td>
					</tr>
					<tr>
						<td class="align-c"><i>12.2</i></td>
						<td><i>Số thuế tài nguyên phải nộp bằng VND đối với thanh toán bằng VND [34]=([32]-[33])x[24]</i></td>
						<td class="align-c"><i>[34]</i></td>
						<td class="align-c"><i>VND</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct34)"/></i></td>
					</tr>
					<tr>
						<td class="align-c"><i>-</i></td>
						<td><i>Số thuế tài nguyên bằng VND quy đổi sang đồng USD [35]=[34]/[24]</i></td>
						<td class="align-c"><i>[35]</i></td>
						<td class="align-c"><i>USD</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct35)"/></i></td>
					</tr>
					<tr>
						<td class="align-c">13</td>
						<td>Số tiền thuế đặc biệt tạm tính phải nộp [36]=[23]x[28]</td>
						<td class="align-c">[36]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct36)"/></td>
					</tr>
					<tr>
						<td class="align-c">14</td>
						<td>Số tiền thuế đặc biệt nộp thừa theo quyết toán kỳ trước chuyển sang</td>
						<td class="align-c">[37]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct37)"/></td>
					</tr>
					<tr>
						<td class="align-c">15</td>
						<td>Số thuế đặc biệt phải nộp sau khi bù trừ với số thuế nộp thừa theo quyết toán kỳ trước [38]=[36]-[37]</td>
						<td class="align-c">[38]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct38)"/></td>
					</tr>
					<tr>
						<td class="align-c"><i>15.1</i></td>
						<td><i>Số thuế đặc biệt phải nộp bằng USD đối với thanh toán bằng USD [39]=[38]x[26]</i></td>
						<td class="align-c"><i>[39]</i></td>
						<td class="align-c"><i>USD</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct39)"/></i></td>
					</tr>
					<tr>
						<td class="align-c"><i>15.2</i></td>
						<td><i>Số thuế đặc biệt phải nộp bằng VND đối với thanh toán bằng VND [40]=([38]-[39])x[24]</i></td>
						<td class="align-c"><i>[40]</i></td>
						<td class="align-c"><i>VND</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct40)"/></i></td>
					</tr>
					<tr>
						<td class="align-c"><i>-</i></td>
						<td><i>Số thuế đặc biệt phải nộp bằng VND quy đổi sang đồng USD [41]=[40]/[24]</i></td>
						<td class="align-c"><i>[41]</i></td>
						<td class="align-c"><i>USD</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct41)"/></i></td>
					</tr>
					<tr>
						<td class="align-c">16</td>
						<td>Số phụ thu tạm tính phải nộp</td>
						<td class="align-c">[42]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct42)"/></td>
					</tr>
					<tr>
						<td class="align-c">17</td>
						<td>Số tiền phụ thu nộp thừa theo quyết toán kỳ trước chuyển sang</td>
						<td class="align-c">[43]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct43)"/></td>
					</tr>
					<tr>
						<td class="align-c">18</td>
						<td>Số tiền phụ thu sau khi bù trừ với số nộp thừa theo quyết toán kỳ trước [44]=[42]-[43]</td>
						<td class="align-c">[44]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct44)"/></td>
					</tr>
					<tr>
						<td class="align-c"><i>18.1</i></td>
						<td><i>Số phụ thu phải nộp bằng USD đối với thanh toán bằng USD [45]=[44]x[26]</i></td>
						<td class="align-c"><i>[45]</i></td>
						<td class="align-c"><i>USD</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct45)"/></i></td>
					</tr>
					<tr>
						<td class="align-c"><i>18.2</i></td>
						<td><i>Số phụ thu phải nộp bằng VND đối với thanh toán bằng VND [46]=([44]-[45])x[24]</i></td>
						<td class="align-c"><i>[46]</i></td>
						<td class="align-c"><i>VND</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct46)"/></i></td>
					</tr>
					<tr>
						<td class="align-c"><i>-</i></td>
						<td><i>Số phụ thu phải nộp bằng VND quy đổi sang đồng USD [47]=[46]/[24]</i></td>
						<td class="align-c"><i>[47]</i></td>
						<td class="align-c"><i>USD</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct47)"/></i></td>
					</tr>
					<tr>
						<td class="align-c">19</td>
						<td>Số thuế TNDN tạm tính phải nộp</td>
						<td class="align-c">[48]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct48)"/></td>
					</tr>
					<tr>
						<td class="align-c">20</td>
						<td>Số tiền thuế TNDN nộp thừa theo quyết toán kỳ trước chuyển sang</td>
						<td class="align-c">[49]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct49)"/></td>
					</tr>
					<tr>
						<td class="align-c">21</td>
						<td>Số tiền thuế TNDN sau khi bù trừ với số thuế nộp thừa theo quyết toán kỳ trước [50]=[48]-[49]</td>
						<td class="align-c">[50]</td>
						<td class="align-c">USD</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct50)"/></td>
					</tr>
					<tr>
						<td class="align-c"><i>21.1</i></td>
						<td><i>Số thuế TNDN phải nộp bằng USD đối với thanh toán bằng USD [51]=[50]x[26]</i></td>
						<td class="align-c"><i>[51]</i></td>
						<td class="align-c"><i>USD</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct51)"/></i></td>
					</tr>
					<tr>
						<td class="align-c"><i>21.2</i></td>
						<td><i>Số thuế TNDN phải nộp bằng VND đối với thanh toán bằng VND [52]=([50]-[51])x[24]</i></td>
						<td class="align-c"><i>[52]</i></td>
						<td class="align-c"><i>VND</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct52)"/></i></td>
					</tr>
					<tr>
						<td class="align-c"><i>-</i></td>
						<td><i>Số thuế TNDN phải nộp bằng VND quy đổi sang đồng USD [53]=[52]/[24]</i></td>
						<td class="align-c"><i>[53]</i></td>
						<td class="align-c"><i>USD</i></td>
						<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct53)"/></i></td>
					</tr>
				</table>
					<xsl:call-template name="tkhaiFooter_01TK_VSP_TT89"/>
					<br/>
				<div><b><u><i>Ghi chú:</i></u> </b></div> 
				<div><i>- Trường hợp Liên doanh Việt-Nga Vietsovpetro khai thác đồng thời dầu thô, condensate và khí thiên nhiên thì kê khai thành từng tờ khai riêng biệt.</i></div>
				<div><i>- Chỉ tiêu [31],[37], [43];[49]: Người nộp thuế khai số tiền thuế và khoản thu còn được bù trừ hoặc còn được hoàn.</i></div>
				<div><i>- USD: đồng đô la Mỹ; VND: đồng Việt Nam.</i></div>
				<table style="page-break-inside: avoid;">
					<tr>
						<td>
							<div id="sigDiv"/>
						</td>
					</tr>
				</table>

			</div>

		</div>
	</xsl:template>		
</xsl:stylesheet>