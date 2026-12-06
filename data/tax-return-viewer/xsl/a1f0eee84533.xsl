<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_01_LNCN_PSC_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				<tr>
					<td class="align-c">
						<b>(Hợp đồng dầu khí Lô <xsl:value-of select="$tkchinh/Header/hopDongDauKhiLo"/>)</b>
					</td>
				</tr>
				<tr>
				        
						<td class="align-c"><b>[01]</b> Dầu thô: [ <xsl:if test="$tkchinh/Header/LoaiDauKhi/ct01 = 'true' "> X </xsl:if>]     
                       <b> [02]</b> Condensate: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct02 = 'true' "> X </xsl:if>]      
                       <b>  [03]</b> Khí thiên nhiên: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct03 = 'true' "> X </xsl:if>]  </td>  
				</tr>

				<tr>
					<td class="align-c">
						<b>[04]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c"><b>[05]</b> Lần xuất bán thứ: <xsl:value-of select="$tkchinh/Header/ct05"/></td>
					<td/>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[06]</b> Lần đầu: [X] <b> [06] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[07]</b> Lần đầu: [ ] <b> [06] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[08]</b> Xuất khẩu: [<xsl:if test="$tkchinh/Header/ct08 = 'true' or $tkchinh/Header/ct08 = '1'  ">x</xsl:if>]      
                        <b>[09]</b> Xuất bán tại Việt Nam: [<xsl:if test="$tkchinh/Header/ct09= 'true' or $tkchinh/Header/ct09 = '1' "> x </xsl:if>]     
                    </td>
				</tr>
				<tr>
					<td class="align-c"><b>[10]</b> Ngày xuất hóa đơn: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ct10,'dd/mm/yyyy')"/></td>
					<td/>
				</tr>
			</table>
			<br/>
			<table width="100%">
				<tr>
					<td colspan="3" style="width:100%;text-align:left">
						<b>[11]</b> Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[12]</b> Mã số thuế người nộp thuế: 
						<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[13]</b> Hợp đồng dầu khí (PSC) lô: <xsl:value-of select="$tkchinh/Header/ct13"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[14]</b> Mã số thuế hợp đồng dầu khí: <xsl:value-of select="$tkchinh/Header/ct14"/>
					</td>
				</tr>
				<tr>
								<td colspan="3">
									<br/>
									<b>[15] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): </b>
									<xsl:choose>
										<xsl:when test="$tkchinh/Header/CT14/donViDuocUyQuyen = 'true' or $tkchinh/Header/CT14/donViDuocUyQuyen = '1' or (not($ttkthue/DLyThue) and string($tkchinh/Header/tenDonViDuocUyQuyen) != '')"><xsl:value-of select="$tkchinh/Header/tenDonViDuocUyQuyen"/></xsl:when>
										<xsl:otherwise><xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/></xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
							<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="3"><b>[16]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/></td>
								</tr>
								<tr>
									<td><b>[17]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số: <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/></td>
									<td colspan="2"><b/> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/></td>
								</tr>
							</xsl:if>
							<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3"><b>[16]</b> Mã số thuế: </td>
								</tr>
								<tr>
									<td><b>[17]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số: </td>
									<td colspan="2"><b/> Ngày: </td>
								</tr>
							</xsl:if>
				
				
			</table>
			<br/>
		</div>
		
	</xsl:template>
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
	<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số  89/2026/TT-BTC  ngày 30/06 /2026 của  Bộ Tài chính) '"/>
	<xsl:variable name="ghiChuPL" select="' '"/>
		 <xsl:call-template name="tkhaiHeader_01_LNCN_PSC_TT89">
		<xsl:with-param name="mauTKhai" select="'01/LNCN-PSC'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		 <div class="content">
					<table class="tkhai_table">
						 <tr>
						   <td class="align-c"><b>STT</b></td>
						   <td class="align-c"><b>Chỉ tiêu</b></td>
						   <td class="align-c"><b>Mã chỉ tiêu</b></td>
						   <td class="align-c"><b>Đơn vị tính</b></td>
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
							<td class="align-l">Sản lượng dầu, khí xuất bán trong kỳ tính thuế</td>
							<td class="align-c">[18]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/CT18/ten_donvitinh)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT18/giaTri)"/></td>
						  </tr> 
						  <tr>
							<td class="align-c">2</td>
							<td class="align-l"><i>Sản lượng dầu thô, condensate, khí thiên nhiên xuất bán quy đổi [19] = [18]x[20]</i></td>
							<td class="align-c"><i>[19]</i></td>
							<td class="align-c"><xsl:value-of select="($tkchinh/CT19/ten_donvitinh)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT19/giaTri)"/></td>
						  </tr>
					     <tr>
							<td class="align-c">3</td>
							<td class="align-l">Hệ số quy đổi</td>
							<td class="align-c"><i>[20]</i></td>
						   <td class="align-c"><xsl:value-of select="($tkchinh/CT20/ten_donvitinh)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT20/giaTri)"/></td>
   						  </tr>	
   						  <tr>
							<td class="align-c">4</td>
							<td class="align-l">Giá bán</td>
							<td class="align-c">[21]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/CT21/ten_donvitinh)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT21/giaTri)"/></td>
   						  </tr>		
   						    <tr>
							<td class="align-c">5</td>
							<td class="align-l">Doanh thu thực hiện [22] = [18]x[21]</td>
							<td class="align-c">[22]</td>
							<td class="align-l">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct22)"/></td>
   						  </tr>		
   						  <tr>
							<td class="align-c">6</td>
							<td class="align-l">Thuế tài nguyên tạm tính phải nộp</td>
							<td class="align-c">[23]</td>
							<td class="align-l">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct23)"/></td>
   						  </tr>
   						   <tr>
							<td class="align-c">7</td>
							<td class="align-l">Thuế xuất khẩu phải nộp</td>
							<td class="align-c">[24]</td>
							<td class="align-l">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct24)"/></td>
   						  </tr>
   						  <tr>
							<td class="align-c">8</td>
							<td class="align-l">Các loại thuế khác, khoản thu khác phải nộp NSNN (nếu có)</td>
							<td class="align-c">[25]</td>
							<td class="align-l">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct25)"/></td>
   						  </tr>
   						   <tr>
							<td class="align-c">9</td>
							<td class="align-l">Dầu, khí thu hồi chi phí </td>
							<td class="align-c">[26]</td>
							<td class="align-l">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct26)"/></td>
   						  </tr>
   						    <tr>
							<td class="align-c">10</td>
							<td class="align-l">Chi phí được trừ khác của PSC </td>
							<td class="align-c">[27]</td>
							<td class="align-l">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct27)"/></td>
   						  </tr>
   						   <tr>
							<td class="align-c">11</td>
							<td class="align-l">Lợi nhuận trước thuế TNDN [28]=[22]-{[23]+ [24]+ [25]+ [26]+ [27]}</td>
							<td class="align-c">[28]</td>
							<td class="align-l">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct28)"/></td>
   						  </tr>	
   						   <tr>
							<td class="align-c">12</td>
							<td class="align-l">Thuế suất thuế TNDN</td>
							<td class="align-c">[29]</td>
							<td class="align-c">%</td>							
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct29)"/></td>
   						  </tr>	
   						     <tr>
							<td class="align-c">13</td>
							<td class="align-l">Thuế TNDN tạm tính [30]=[28]x[29]</td>
							<td class="align-c">[30]</td>
							<td class="align-l">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct30)"/></td>
   						  </tr>	
   						     <tr>
							<td class="align-c">14</td>
							<td class="align-l">Lãi dầu, khí sau thuế tạm tính [31]=[28]-[30]</td>
							<td class="align-c">[31]</td>
							<td class="align-l">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct31)"/></td>
   						  </tr>
   						     <tr>
							<td class="align-c">15</td>
							<td class="align-l">Tỷ lệ chia cho nước chủ nhà</td>
							<td class="align-c">[32]</td>
							<td class="align-c">%</td>							
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct32)"/></td>
   						  </tr>
   						    <tr>
							<td class="align-c">16</td>
							<td class="align-l">Lãi dầu, khí sau thuế của nước chủ nhà [33]= [31] x [32]</td>
							<td class="align-c">[33]</td>
							<td class="align-l">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct33)"/></td>
   						  </tr>	
   						    <tr>
							<td class="align-c">17</td>
							<td class="align-l">Chi phí được trừ khác của nước chủ nhà tại PSC theo pháp luật dầu khí</td>
							<td class="align-c">[34]</td>
							<td class="align-l">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct34)"/></td>
   						  </tr>
   						   <tr>
							<td class="align-c">18</td>
							<td class="align-l">Thu nhập khác/các khoản chia khác của nước chủ nhà</td>
							<td class="align-c">[35]</td>
							<td class="align-l">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct35)"/></td>
   						  </tr>
						  <tr>
							<td class="align-c">19</td>
							<td class="align-l">Phí quản lý, giám sát các Hợp đồng dầu khí theo quy định</td>
							<td class="align-c">[36]</td>
							<td class="align-l">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct36)"/></td>
   						  </tr>
						  <tr>
							<td class="align-c">20</td>
							<td class="align-l">Lãi dầu, khí nước chủ nhà còn lại của Hợp đồng dầu khí [37]={[33]-[34]-[36]}+[35]</td>
							<td class="align-c">[37]</td>
							<td class="align-l">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct37)"/></td>
   						  </tr>
   						  <tr>
							<td class="align-c">21</td>
							<td class="align-l">Tỷ lệ (%) nộp ngân sách nhà nước</td>
							<td class="align-c">[38]</td>
							<td class="align-c">%</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct38)"/></td>
   						  </tr>
   						  <tr>
							<td class="align-c">22</td>
							<td class="align-l">Tỷ lệ (%) để lại Công ty mẹ - PVN</td>
							<td class="align-c">[39]</td>
							<td class="align-c">%</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct39)"/></td>
   						  </tr>
   						  <tr>
							<td class="align-c">23</td>
							<td class="align-l">Số tiền phải nộp vào ngân sách nhà nước [40] = ([33]-[34]-[36])x[38] + [35]</td>
							<td class="align-c">[40]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct40)"/></td>
   						  </tr>
						  <tr>
							<td class="align-c">24</td>
							<td class="align-l">Số tiền nộp về Công ty mẹ - PVN [41] = [39] x ([33]-[34]-[36])</td>
							<td class="align-c">[41]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct41)"/></td>
   						  </tr>
						  <tr>
							<td class="align-c">25</td>
							<td class="align-l">Số tiền LNCN nộp thừa theo quyết toán kỳ trước chuyển sang (nếu có)</td>
							<td class="align-c">[42]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct42)"/></td>
   						  </tr>
						  <tr>
							<td class="align-c">26</td>
							<td class="align-l">Số tiền phải nộp sau khi bù trừ với số quyết toán chuyển sang [43]=[40]-[42]</td>
							<td class="align-c">[43]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct43)"/></td>
   						  </tr>
						   <tr>
							<td class="align-c"><i>26.1</i></td>
							<td class="align-l"><i>Số tiền LNCN tạm tính bằng USD đối với thanh toán bằng USD [44]=[43]x[47]</i></td>
							<td class="align-c"><i>[44]</i></td>
							<td class="align-c"><i>USD</i></td>
							<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct44)"/></i></td>
   						  </tr>
   						  <tr>
							<td class="align-c"><i>26.2</i></td>
							<td class="align-l"><i>Số tiền LNCN tạm tính bằng VND đối với thanh toán bằng VND [45]=([43]-[44])x[48]</i></td>
							<td class="align-c"><i>[45]</i></td>
							<td class="align-c"><i>VND</i></td>
							<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct45)"/></i></td>
   						  </tr>
						  <tr>
							<td class="align-c"><i>26.3</i></td>
							<td class="align-l"><i>Số tiền LNCN tạm tính bằng VND quy đổi sang USD [46]=[45]/[48]</i></td>
							<td class="align-c"><i>[46]</i></td>
							<td class="align-c"><i>USD</i></td>
							<td class="align-r"><i><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct46)"/></i></td>
   						  </tr>
   						  <tr>
							<td class="align-c">27</td>
							<td class="align-l">Tỷ lệ thanh toán bằng USD</td>
							<td class="align-c">[47]</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct47)"/></td>
   						 </tr>
						 <tr>
							<td class="align-c">28</td>
							<td class="align-l">Tỷ giá khai thuế quy đổi</td>
							<td class="align-c">[48]</td>
							<td class="align-c">VND/USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct48)"/></td>
   						 </tr>						 
   					</table>
		 </div>		
      </div>	  
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter_01TK_VSP_TT89"/> 
<div id="sigDiv"/>
</td>
</tr>
</table>
	</xsl:template>		
</xsl:stylesheet>