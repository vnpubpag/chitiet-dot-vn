<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader_01DNHUY">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
                    <td><b><xsl:value-of select="translate($ttkthue/NNT/tenNNT,$smallcase,$uppercase)"/> </b><br/>Số: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/so"/></td>					
					<td style="width:60%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>
						<i><xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>, ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
            </td>
					<td style="width:15% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>
				<br/>
				<tr>
					<td class="tentkhai" colspan="4">
						<xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
					</td>
				</tr>
				<tr>
					<td class="mtatentkhai">
						<div style="width:80% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
				<!--<tr>
					<td class="align-c" colspan="4"> [01] Trường hợp hoàn thuế trước, kiểm tra sau [<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct01_1='true'">x</xsl:if>] <br/>     Trường hợp kiểm tra trước, hoàn thuế sau  [<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/ct01_2='true'">x</xsl:if>]
						
					</td>
				</tr>-->
				
			</table>
			<br/>
			<div style="width:90%;text-align:center">Kính gửi: <xsl:value-of select="$tkchinh/Header/tenCoQuanThue"/></div><br/><br/>
			<table class="ttinnnt_table">
				<tr>
					<td colspan="4">
					Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="4">
					Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<!--<tr>
					<td>
						<b>[03]</b> CMND/Hộ chiếu số:
					</td>
					<td>
						Ngày cấp:
					</td>
					<td>
						Nơi cấp:
					</td>
					<td>
						Quốc tịch: 
					</td>
				</tr>-->
				<tr>
					<td>
					 Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
			
					<!--<tr colspan="4">
						<td>
							<b>[13]</b> Địa chỉ: 
                        </td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[14]</b> Quận/Huyện: 
                        </td>
						<td colspan="2">
							<b>[15] </b>Tỉnh/Thành phố: 
                        </td>
					</tr>
					<tr>
						<td>
							<b>[16]</b> Điện thoại: 
                        </td>
						<td>
							<b>[17]</b> Fax: 
                        </td>
						<td colspan="2">
							<b>[18]</b> E-mail: 
                        </td>
					</tr>-->
					
			</table>
		</div>
		<div class="giahan_div">
			<xsl:if test="$ttkthue/TKhaiThue/giaHan">
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = 'true' ">
					<table>
						<tr>
							<td>[X]Gia hạn
                            </td>
						</tr>
						<tr>
							<td>Trường hợp được gia hạn: <xsl:value-of select="$tkchinh/lyDoGiaHan"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = '' ">
					<table>
						<tr>
							<td>[]Gia hạn
                            </td>
						</tr>
					</table>
				</xsl:if>
			</xsl:if>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01HT">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table width="100%">
			<tr>
				<td width="30%">
				<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
					<td colspan="1" width="25%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
	
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>

				<td colspan="1" width="45%" align="center">
				<b>NGƯỜI NỘP THUẾ hoặc  <br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
				</td>
			</tr>
			<tr>
				
				<td>
					Họ và tên: <br/>
					Chứng chỉ hành nghề số:
				</td>
				
				<td>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
	
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
		
					<td class="align-c">
					
				
					<i>(Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
			
				
			</tr>
	
			<tr>
				
				<td/>
				<td/>
				<td class="align-c">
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
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="hoantratructiep" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/NoiDungDNHT/HThucDNHT/HoanTraTrucTiep"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_01DNHUY">
		<xsl:with-param name="mauTKhai" select="'01/ĐNHUY'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>  
		<xsl:with-param name="ghuchuTK" select="''"/> 
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		<div class="content">
		<br/>
		<div>Đề nghị cơ quan thuế: <xsl:value-of select="$tkchinh/Header/tenCoQuanThue"/> thực hiện huỷ hồ sơ đề nghị hoàn thuế có các thông tin như sau:</div>
		<div><b>1. Tên hồ sơ đề nghị hủy</b></div>
		<div><tr>
					<td class="align-c" colspan="4">[<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/tenHosoDeNghiHuy/nopThua_01_DNXLNT='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/tenHosoDeNghiHuy/nopThua_01_DNXLNT= '1' "> x</xsl:if>] Văn bản đề nghị xử lý số tiền thuế, tiền chậm nộp, tiền phạt nộp thừa mẫu số 01/ĐNXLNT<br/>  
[<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/tenHosoDeNghiHuy/hoan_01_HT='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/tenHosoDeNghiHuy/hoan_01_HT='1' ">x</xsl:if>] Giấy đề nghị hoàn trả khoản thu ngân sách nhà nước mẫu số 01/HT<br/>
[<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/tenHosoDeNghiHuy/hoan_01a_DNHT='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/tenHosoDeNghiHuy/hoan_01a_DNHT= '1' ">x</xsl:if>] Giấy đề nghị hoàn trả khoản thu ngân sách nhà nước mẫu số 01a/ĐNHT <br/>
[<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/tenHosoDeNghiHuy/hoan_02_HT='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/tenHosoDeNghiHuy/hoan_02_HT= '1' ">x</xsl:if>] Giấy đề nghị hoàn trả khoản thu ngân sách nhà nước mẫu số 02/HT<br/>
					</td>
				</tr>
				</div>
				<div><b>2. Thông tin hồ sơ đề nghị hủy</b></div>
				<div>Tên người nộp thuế đề nghị hoàn: <xsl:value-of select="$tkchinh/TTHoSo/tenNNT"/> , Mã số thuế: <xsl:value-of select="$tkchinh/TTHoSo/mst"/>  </div>
				<div>Văn bản đề nghị hoàn thuế số: <xsl:value-of select="$tkchinh/TTHoSo/hoanThue_so"/> ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTHoSo/hoanThue_ngay,'dd/mm/yyyy')"/> </div>
				<div>Mã giao dịch điện tử (nếu có): <xsl:value-of select="$tkchinh/TTHoSo/maGiaoDich"/></div>
				<div>Được cơ quan thuế tiếp nhận theo Thông báo số  <xsl:value-of select="$tkchinh/TTHoSo/thongBao_so"/>  ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TTHoSo/thongBao_ngay,'dd/mm/yyyy')"/> về việc tiếp nhận hồ sơ đề nghị hoàn thuế. </div>
		      <div>Lý do đề nghị hủy: <xsl:value-of select="$tkchinh/TTHoSo/lyDo"/></div>
                           

<table style="page-break-inside: avoid;">
<tr>
<td>	   
	 <xsl:call-template name="tkhaiFooter_01HT"/>
	<div class="ghichu">
	 <div><b> <i><u>Ghi chú:</u></i></b></div><br/>
	 <div>  <i>- “Trường hợp đề nghị hoàn thuế”: Ghi rõ đề nghị hoàn trả theo quy định tại điểm, khoản, Điều của văn bản quy phạm pháp luật có liên quan; </i></div>
	 <div>  <i>- “Ghi chú” tại mục bù trừ: Ghi rõ phải nộp theo văn bản của Kiểm toán nhà nước, Thanh tra tài chính, Thanh tra chính phủ, cơ quan có thẩm quyền khác (nếu có);</i></div>
	<!--<div>  <i>- “Quyết định thu/Tờ khai hải quan”: Ghi Quyết định hành chính của cơ quan có thẩm quyền hoặc tờ khai hải quan có nợ thuế chưa nộp NSNN.</i></div>
	<div>  <i>- “Nộp vào tài khoản”: Đánh dấu “V” vào cột tài khoản có liên quan.</i></div>
	<div>  <i>- KBNN: Kho bạc Nhà nước.</i></div>
	<div>  <i>- NSNN: Ngân sách Nhà nước.</i></div>
	<div>  <i>- GTGT: Giá trị gia tăng.</i></div> -->	  	 
	</div>
	<br/>
<div id="sigDiv"/>
</td>
</tr>
</table>
			
		</div>	
		</div>
	</xsl:template>		
</xsl:stylesheet>