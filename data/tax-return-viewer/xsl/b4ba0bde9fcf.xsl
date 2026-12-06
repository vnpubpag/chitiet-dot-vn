<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader_01TTS">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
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
				<tr>
					<td class="tentkhai">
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
				
				<tr>
				   <td class="align-c">
					<b>[01]</b> Kỳ tính thuế:
				  	<xsl:if test="$kieuKy='Y'">  <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
						
					</xsl:if>
				
					
					<xsl:if test="$kieuKy='Q'">  <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>  <br/>
					
					 Kỳ thanh toán: Từ ngày: <xsl:value-of select="$tuNgay"/> 	
               	
               	
               	
               Đến ngày: <xsl:value-of select="$denNgay"/>

					
					</xsl:if>
				</td>	
				
				
				</tr>		
				
				
				
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			</table>
			<br/>
			<table class="ttinnnt_table">
				<tr>
					<td colspan="3">
						<b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05] Mã số thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[06] </b> Địa chỉ liên hệ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[07] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						<b>[08] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
					</td>
					<td>
						<b>[09]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				<tr>
					<td>
					<b>[10]</b>Số CMND (trường hợp cá nhân quốc tịch Việt Nam): <xsl:value-of select="$tkchinh/Header/ct10"/>
					</td>
				</tr>
				<tr>
					<td>
					<b>[11]</b> Hộ chiếu (trường hợp cá nhân không có quốc tịch Việt nam): <xsl:value-of select="$tkchinh/Header/ct11"/>
					</td>
				</tr>
				<xsl:if test="not($ttkthue/DLyThue)">
				    <tr>
						<td colspan="3"><br/><b>[12] Tên đại lý thuế (nếu có): </b></td>
				    </tr>
					<tr>
						<td colspan="3"><b>[13] Mã số thuế: </b></td>
					</tr>
					<tr colspan="3">
						<td><b>[14]</b> Địa chỉ: </td>
					</tr>
					<tr>
						<td><b>[15]</b> Quận/Huyện: </td>
						<td colspan="2"><b>[16] </b>Tỉnh/Thành phố: </td>
					</tr>
					<tr>
						<td><b>[17]</b> Điện thoại: </td>
						<td>
							<b>[18]</b> Fax: 
                        </td>
						<td>
							<b>[19]</b> E-mail: 
                        </td>
					</tr>
					
					<tr>
						<td>
							<b>[20] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
					
				</xsl:if>
				
				
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<br/>
							<b>[12] Tên đại lý thuế (nếu có): </b>
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[13] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr colspan="3">
						<td>
							<b>[14]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[15]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
						</td>
						<td colspan="2">
							<b>[16] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[17]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
						</td>
						<td>
							<b>[18]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
						</td>
						<td>
							<b>[19]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[20] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
					<tr>
					<td>
					<b>[21]</b> Văn bản uỷ quyền (nếu có): Số: <xsl:value-of select="$tkchinh/Header/CT21/so"/> ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ngay,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ngay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ngay,'yyyy')"/>)
					</td> 
					</tr>
				
					<tr>
						<td>
						<b>[22]</b>Tổ chức nộp thuế thay (nếu có): <xsl:value-of select="$tkchinh/Header/ToChucNopThueThay/ct22"/>
						</td>
					</tr>
				    <tr>
						<td>
						<b>[23]</b> Mã số thuế: <xsl:value-of select="$tkchinh/Header/ToChucNopThueThay/ct23"/>
						</td>
					</tr>
				    <tr>
						<td>
						<b>[24]</b> Địa chỉ: <xsl:value-of select="$tkchinh/Header/ToChucNopThueThay/ct24"/>
						</td>
					</tr>
				    <tr>
						<td>
						<b>[25]</b> Điện thoại: <xsl:value-of select="$tkchinh/Header/ToChucNopThueThay/ct25"/>
						</td>
						<td>
						<b>[26]</b>] Fax: <xsl:value-of select="$tkchinh/Header/ToChucNopThueThay/ct26"/>
						</td>
						<td>
						<b>[27]</b> Email: <xsl:value-of select="$tkchinh/Header/ToChucNopThueThay/ct25"/>
						</td>
					</tr>
				<tr>
						<td><b>Tờ khai năm đầu tiên [<xsl:if test="$tkchinh/Header/toKhaiNamDauTien='true'">x</xsl:if>] </b></td>
				
				</tr>
				<tr>
						<td><b>Hợp đồng khai, nộp thuế 1 lần [<xsl:if test="$tkchinh/Header/hdKhaiNopMotLan='true'">x</xsl:if>]</b></td>
				</tr>
				<tr>
						<td><b>Tờ khai của kỳ khai thuế đầu tiên của hợp đồng mới/hợp đồng đã khai có thay đổi [<xsl:if test="$tkchinh/Header/toKhaiKyDauTien='true'">x</xsl:if>]</b></td>
				</tr>
				<tr>
						<td><b>Mã hợp đồng: <xsl:value-of select="$tkchinh/Header/maHDong"/></b></td>
					</tr>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 92/2015/TT-BTC ngày 15/6/2015 của Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader_01TTS">
		<xsl:with-param name="mauTKhai" select="'01/TTS'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng cho cá nhân có hoạt động cho thuê tài sản hoặc tổ chức khai thay)'"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
            
                      	<div> <b>A. PHẦN CÁ NHÂN KÊ KHAI NGHĨA VỤ THUẾ</b> </div>	
							<br/>
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
						        <table class="tkhai_table">
									<tr>
										<td class="align-c"><b>STT</b></td>
										<td class="align-c"><b>Chỉ tiêu</b></td>
										<td class="align-c"><b>Mã chỉ tiêu</b></td>
										<td class="align-c"><b>Số tiền</b></td>
									</tr>
									<tr>
										<td class="align-c">1</td>
										<td>Tổng doanh thu phát sinh trong kỳ</td>
										<td class="align-c"><b>[28]</b></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct28)"/></td>
									</tr>
									<tr>
										<td class="align-c">2</td>
										<td>Tổng doanh thu tính thuế </td>
										<td class="align-c"><b>[29]</b></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct29)"/></td>
									</tr>

									<tr>
										<td class="align-c">3</td>
										<td>Tổng số thuế GTGT phải nộp</td>
										<td class="align-c"><b>[30]</b></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct30)"/></td>
									</tr>
									<tr>
										<td class="align-c">4</td>
										<td>Tổng số thuế TNCN phát sinh trong kỳ</td>
										<td class="align-c"><b>[31]</b></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct31)"/></td>
									</tr>
									<tr>
										<td class="align-c">5</td>
										<td>Doanh thu làm căn cứ tính giảm thuế</td>
										<td class="align-c"><b>[32]</b></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct32)"/></td>
									</tr>
									<tr>
										<td class="align-c">6</td>
										<td>Số thuế TNCN được giảm</td>
										<td class="align-c"><b>[33]</b></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct33)"/></td>
									</tr>
									<tr>
										<td class="align-c">7</td>
										<td>Tiền phạt, bồi thường mà bên cho thuê nhận được theo thoả thuận tại hợp đồng (nếu có)</td>
										<td class="align-c"><b>[34]</b></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct34)"/></td>
									</tr>
									<tr>
										<td class="align-c">8</td>
										<td>Tổng số thuế TNCN phải nộp từ tiền nhận bồi thường, phạt vi phạm hợp đồng (nếu có)</td>
										<td class="align-c"><b>[35]</b></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct35)"/></td>
									</tr>
									<tr>
										<td class="align-c">9</td>
										<td><b>Tổng số thuế TNCN phải nộp [36]=[31]-[33]+[35]</b></td>
										<td class="align-c"><b>[36]</b></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CaNhanKeKhai/ct36)"/></td>
									</tr>
								</table>
								<div><i>(TNCN: Thu nhập cá nhân; GTGT: Giá trị gia tăng)</i></div>
							<div><b>B.  PHẦN CƠ QUAN THUẾ GHI THÔNG TIN HỖ TRỢ NGƯỜI NỘP THUẾ THỰC HIỆN NGHĨA VỤ THUẾ </b></div>
							<div>Đề nghị Ngân hàng/Kho bạc Nhà nước <b>[37]</b> <xsl:value-of select="$tkchinh/CQTGhiThongTin/ct37"/> trích tài khoản số <b>[38]</b>: <xsl:value-of select="$tkchinh/CQTGhiThongTin/ct38"/> hoặc thu tiền mặt để nộp NSNN vào KBNN <xsl:value-of select="($tkchinh/CQTGhiThongTin/tenKhoBacNN)"/></div>
							<div>Cơ quan thuế quản lý khoản thu: <xsl:value-of select="$tkchinh/CQTGhiThongTin/tenCQTQLyKThu"/></div>
							<div>Tổng số thuế phải nộp NSNN: <xsl:value-of select="ihtkk:formatNumber($tkchinh/CQTGhiThongTin/soTienNopNSNN)"/> đồng. Trong đó:</div>
							<div>- Số thuế GTGT (tiểu mục 1701): <xsl:value-of select="ihtkk:formatNumber($tkchinh/CQTGhiThongTin/soThueGTGT)"/> đồng.</div>
							<div>- Số thuế TNCN (tiểu mục 1014): <xsl:value-of select="ihtkk:formatNumber($tkchinh/CQTGhiThongTin/soThueTNCN)"/> đồng.</div>
                      
		</div>	
		</div>
		<xsl:call-template name="tkhaiFooter">
	</xsl:call-template>
	<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>